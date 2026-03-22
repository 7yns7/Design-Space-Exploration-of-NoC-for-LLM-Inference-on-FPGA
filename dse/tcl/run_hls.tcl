###############################################################################
# run_hls.tcl
# Re-synthétise le matmul HLS avec des paramètres différents
# Utilise des defines C pour modifier le comportement sans changer le source
#
# Usage: vitis_hls -f run_hls.tcl -tclargs <partition_factor> <pipeline_ii> <unroll_factor> <output_dir>
###############################################################################

# Vivado HLS may prepend invocation tokens in argv when called with "-f script".
# Normalize argv to keep only user parameters:
#   <partition_factor> <pipeline_ii> <unroll_factor> <output_dir> [clock] [tile]
set user_argv $argv
if {[llength $user_argv] >= 2 && [lindex $user_argv 0] eq "-f"} {
    set user_argv [lrange $user_argv 2 end]
}
if {[llength $user_argv] >= 1 && [lindex $user_argv 0] eq "-tclargs"} {
    set user_argv [lrange $user_argv 1 end]
}
if {[llength $user_argv] >= 1 && [string match "*.tcl" [file tail [lindex $user_argv 0]]]} {
    set user_argv [lrange $user_argv 1 end]
}

if {[llength $user_argv] < 4} {
    puts "ERREUR: arguments insuffisants pour run_hls.tcl"
    puts "argv brut: $argv"
    puts "argv user: $user_argv"
    exit 2
}

set PARTITION_FACTOR [lindex $user_argv 0]
set PIPELINE_II      [lindex $user_argv 1]
set UNROLL_FACTOR    [lindex $user_argv 2]
set OUTPUT_DIR       [lindex $user_argv 3]
set CLK_PERIOD       [expr {[llength $user_argv] > 4 ? [lindex $user_argv 4] : "10"}]
set TILE_SIZE        [expr {[llength $user_argv] > 5 ? [lindex $user_argv 5] : "16"}]

set BASE_DIR [file normalize [file dirname [info script]]/../..]
set MATMUL_SRC_DIR "${BASE_DIR}/matmul_hls"

puts "============================================================"
puts "  HLS Synthesis: matmul"
puts "  PARTITION=$PARTITION_FACTOR II=$PIPELINE_II UNROLL=$UNROLL_FACTOR"
puts "  CLK_PERIOD=$CLK_PERIOD ns  TILE_SIZE=$TILE_SIZE"
puts "============================================================"

# Créer un nouveau projet HLS dans le output dir
cd $OUTPUT_DIR
open_project matmul_prj -reset
set_top matmul

# Ajouter les sources avec les defines
# Note: le source original utilise des pragmas hardcodés
# On utilise un wrapper qui lit les defines
add_files \
    -cflags "-DPARTITION_FACTOR=${PARTITION_FACTOR} -DPIPELINE_II=${PIPELINE_II} -DUNROLL_FACTOR=${UNROLL_FACTOR} -DTILE_SIZE=${TILE_SIZE}" \
    "${MATMUL_SRC_DIR}/matmul.cpp"
add_files "${MATMUL_SRC_DIR}/matmul.h"

open_solution "solution1" -reset
set_part {xc7z020clg484-1}
create_clock -period $CLK_PERIOD -name default

# Config des directives dynamiques via TCL
# (en complément des pragmas dans le source)
if {$PARTITION_FACTOR > 1} {
    set_directive_array_partition -type cyclic -factor $PARTITION_FACTOR -dim 2 "matmul" A_local
    set_directive_array_partition -type cyclic -factor $PARTITION_FACTOR -dim 1 "matmul" B_local
    set_directive_array_partition -type cyclic -factor $PARTITION_FACTOR -dim 2 "matmul" C_local
}

# Pipeline configurable — target the inner loops (where #pragma HLS PIPELINE is)
set_directive_pipeline -II $PIPELINE_II "matmul/LOAD_A_COL"
set_directive_pipeline -II $PIPELINE_II "matmul/LOAD_B_COL"
set_directive_pipeline -II $PIPELINE_II "matmul/COMPUTE_J"
set_directive_pipeline -II $PIPELINE_II "matmul/STORE_C_COL"

# Unroll du inner loop
if {$UNROLL_FACTOR > 1} {
    set_directive_unroll -factor $UNROLL_FACTOR "matmul/COMPUTE_K"
}

# Synthèse
csynth_design

# Export IP (Vivado HLS 2019.1: no -output option).
# Keep VLNV compatible with create_design.tcl (ensta:hls:matmul:1.0).
if {[catch {
    export_design -format ip_catalog \
        -vendor ensta \
        -library hls \
        -ipname matmul \
        -version 1.0
} export_err]} {
    puts "WARN: export_design failed: $export_err"
}

# Parser et écrire les résultats
set rpt_file "matmul_prj/solution1/syn/report/matmul_csynth.rpt"
if {[file exists $rpt_file]} {
    file copy -force $rpt_file "${OUTPUT_DIR}/matmul_csynth.rpt"
}

# Écrire un CSV de métriques HLS
set csv_fp [open "${OUTPUT_DIR}/hls_metrics.csv" w]
puts $csv_fp "metric,value"
puts $csv_fp "partition_factor,$PARTITION_FACTOR"
puts $csv_fp "pipeline_ii,$PIPELINE_II"
puts $csv_fp "unroll_factor,$UNROLL_FACTOR"
puts $csv_fp "clock_period,$CLK_PERIOD"
puts $csv_fp "tile_size,$TILE_SIZE"

# Lire le rapport XML pour des métriques précises
set xml_file "matmul_prj/solution1/syn/report/matmul_csynth.xml"
if {[file exists $xml_file]} {
    set fp [open $xml_file r]
    set xml_content [read $fp]
    close $fp
    
    # Extraire latency
    if {[regexp {<Best-caseLatency>(\d+)</Best-caseLatency>} $xml_content -> val]} {
        puts $csv_fp "latency_best,$val"
    }
    if {[regexp {<Worst-caseLatency>(\d+)</Worst-caseLatency>} $xml_content -> val]} {
        puts $csv_fp "latency_worst,$val"
    }
    if {[regexp {<Best-caseRealTimeLatency>(.*?)</Best-caseRealTimeLatency>} $xml_content -> val]} {
        puts $csv_fp "realtime_latency_best,$val"
    }
    if {[regexp {<Worst-caseRealTimeLatency>(.*?)</Worst-caseRealTimeLatency>} $xml_content -> val]} {
        puts $csv_fp "realtime_latency_worst,$val"
    }
    
    # Extraire resources
    if {[regexp {<BRAM_18K>(\d+)</BRAM_18K>} $xml_content -> val]} {
        puts $csv_fp "bram,$val"
    }
    if {[regexp {<DSP48E>(\d+)</DSP48E>} $xml_content -> val]} {
        puts $csv_fp "dsp,$val"
    }
    if {[regexp {<FF>(\d+)</FF>} $xml_content -> val]} {
        puts $csv_fp "ff,$val"
    }
    if {[regexp {<LUT>(\d+)</LUT>} $xml_content -> val]} {
        puts $csv_fp "lut,$val"
    }
    if {[regexp {<EstimatedClockPeriod>(.*?)</EstimatedClockPeriod>} $xml_content -> val]} {
        puts $csv_fp "estimated_clock,$val"
    }
}

close $csv_fp
puts "  HLS métriques sauvées dans: ${OUTPUT_DIR}/hls_metrics.csv"

exit
