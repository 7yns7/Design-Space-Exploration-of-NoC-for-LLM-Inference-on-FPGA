###############################################################################
# run_synth.tcl
# Run synthesis + implementation, extract utilization/timing/power metrics,
# and save a summary CSV.
#
# Usage: vivado -mode batch -source run_synth.tcl -tclargs <output_dir> [bit]
###############################################################################

set OUTPUT_DIR [expr {[llength $argv] > 0 ? [lindex $argv 0] : "."}]
# Optional 2nd arg: "1" to generate bitstream + export HDF (board mode)
set GENERATE_BITSTREAM [expr {[llength $argv] > 1 ? [lindex $argv 1] : "0"}]

set BASE_DIR [file normalize [file dirname [info script]]/../..]
set DSE_PROJECT_DIR "${BASE_DIR}/dse/dse_project"

puts "============================================================"
puts "  Synthesis + Implementation"
puts "============================================================"

open_project ${DSE_PROJECT_DIR}/dse_project.xpr

# Project uses synth_1 by default.
set synth_run "synth_1"
puts "  Using synthesis run: $synth_run"

reset_run $synth_run
launch_runs $synth_run -jobs 4
wait_on_run $synth_run

open_run $synth_run -name $synth_run

# --- Post-synthesis reports ---
set util_rpt "${OUTPUT_DIR}/utilization_synth.rpt"
report_utilization -file $util_rpt

set timing_rpt "${OUTPUT_DIR}/timing_synth.rpt"
report_timing_summary -file $timing_rpt

# Synthesis timing metrics
set wns [get_property STATS.WNS [get_runs $synth_run]]
set tns [get_property STATS.TNS [get_runs $synth_run]]
set whs [get_property STATS.WHS [get_runs $synth_run]]
if {$wns eq ""} { set wns 0.0 }
if {$tns eq ""} { set tns 0.0 }
if {$whs eq ""} { set whs 0.0 }

puts "  WNS (Worst Negative Slack): $wns ns"
puts "  TNS (Total Negative Slack):  $tns ns"
puts "  WHS (Worst Hold Slack):      $whs ns"

# --- Implementation ---
if {$GENERATE_BITSTREAM == "1"} {
    puts "  Running implementation + bitstream generation..."
    reset_run impl_1
    launch_runs impl_1 -to_step write_bitstream -jobs 4
    wait_on_run impl_1
} else {
    reset_run impl_1
    launch_runs impl_1 -jobs 4
    wait_on_run impl_1
}

set impl_wns [get_property STATS.WNS [get_runs impl_1]]
set impl_tns [get_property STATS.TNS [get_runs impl_1]]
if {$impl_wns eq ""} { set impl_wns 0.0 }
if {$impl_tns eq ""} { set impl_tns 0.0 }

puts "  \[IMPL\] WNS: $impl_wns ns"
puts "  \[IMPL\] TNS: $impl_tns ns"

open_run impl_1 -name impl_1

# --- Post-implementation reports ---
set impl_util_rpt "${OUTPUT_DIR}/utilization_impl.rpt"
report_utilization -file $impl_util_rpt
report_utilization -hierarchical -file "${OUTPUT_DIR}/utilization_hier.rpt"

set impl_timing_rpt "${OUTPUT_DIR}/timing_impl.rpt"
report_timing_summary -file $impl_timing_rpt

set power_rpt "${OUTPUT_DIR}/power_impl.rpt"
report_power -file $power_rpt

# --- Write summary CSV ---
set csv_fp [open "${OUTPUT_DIR}/synth_metrics.csv" w]
puts $csv_fp "metric,value"
puts $csv_fp "status,OK"
puts $csv_fp "synth_wns,$wns"
puts $csv_fp "synth_tns,$tns"
puts $csv_fp "synth_whs,$whs"
puts $csv_fp "impl_wns,$impl_wns"
puts $csv_fp "impl_tns,$impl_tns"

# Parse utilization from post-impl report
set fp [open $impl_util_rpt r]
set content [read $fp]
close $fp

foreach line [split $content "\n"] {
    if {[regexp {^\|\s*Slice LUTs\*?\s*\|\s*(\d+)\s*\|\s*\d+\s*\|\s*(\d+)} $line -> used avail]} {
        puts $csv_fp "lut_used,$used"
        puts $csv_fp "lut_avail,$avail"
    }
    if {[regexp {^\|\s*Slice Registers\s*\|\s*(\d+)\s*\|\s*\d+\s*\|\s*(\d+)} $line -> used avail]} {
        puts $csv_fp "ff_used,$used"
        puts $csv_fp "ff_avail,$avail"
    }
    if {[regexp {^\|\s*Block RAM Tile\s*\|\s*([0-9.]+)\s*\|\s*\d+\s*\|\s*(\d+)} $line -> used avail]} {
        puts $csv_fp "bram_used,$used"
        puts $csv_fp "bram_avail,$avail"
    }
    if {[regexp {^\|\s*DSPs\s*\|\s*(\d+)\s*\|\s*\d+\s*\|\s*(\d+)} $line -> used avail]} {
        puts $csv_fp "dsp_used,$used"
        puts $csv_fp "dsp_avail,$avail"
    }
}

# Parse power report
set pfp [open $power_rpt r]
set pcontent [read $pfp]
close $pfp

foreach pline [split $pcontent "\n"] {
    if {[regexp {^\|\s*Total On-Chip Power \(W\)\s*\|\s*([0-9.]+)} $pline -> pval]} {
        puts $csv_fp "total_power_w,$pval"
    }
    if {[regexp {^\|\s*Dynamic \(W\)\s*\|\s*([0-9.]+)} $pline -> pval]} {
        puts $csv_fp "dynamic_power_w,$pval"
    }
}

close $csv_fp
puts "  Metrics saved to: ${OUTPUT_DIR}/synth_metrics.csv"

# =============================================================================
# Bitstream + HDF export (board mode only)
# =============================================================================
if {$GENERATE_BITSTREAM == "1"} {
    set impl_dir "${DSE_PROJECT_DIR}/dse_project.runs/impl_1"

    # Copy bitstream
    set bit_files [glob -nocomplain ${impl_dir}/*.bit]
    if {[llength $bit_files] > 0} {
        file copy -force [lindex $bit_files 0] "${OUTPUT_DIR}/design.bit"
        puts "  Bitstream: ${OUTPUT_DIR}/design.bit"
    } else {
        puts "  WARNING: No .bit file found in ${impl_dir}"
    }

    # The .sysdef file (= HDF) is often generated with the bitstream
    set sysdef_files [glob -nocomplain ${impl_dir}/*.sysdef]
    if {[llength $sysdef_files] > 0} {
        file copy -force [lindex $sysdef_files 0] "${OUTPUT_DIR}/design.hdf"
        puts "  HDF: ${OUTPUT_DIR}/design.hdf"
    } else {
        puts "  Generating HDF manually..."
        catch {
            set hwdef "${OUTPUT_DIR}/design.hwdef"
            write_hwdef -force -file $hwdef
            if {[llength $bit_files] > 0} {
                write_sysdef -force -hwdef $hwdef \
                    -bitfile [lindex $bit_files 0] \
                    -file "${OUTPUT_DIR}/design.hdf"
                puts "  HDF: ${OUTPUT_DIR}/design.hdf"
            }
        }
    }
}

close_project
