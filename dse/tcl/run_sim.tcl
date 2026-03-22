###############################################################################
# run_sim.tcl
# Lance la simulation comportementale du design et collecte les métriques
# de timing : latence AP_DONE des matmul, contention crossbar, TXN_DONE
# des traffic generators restants (myipAxi4)
#
# Usage: vivado -mode batch -source run_sim.tcl -tclargs <sim_time_ns> <output_csv>
###############################################################################

set SIM_TIME    [expr {[llength $argv] > 0 ? [lindex $argv 0] : "10000"}]
set OUTPUT_CSV  [expr {[llength $argv] > 1 ? [lindex $argv 1] : "sim_results.csv"}]

set BASE_DIR [file normalize [file dirname [info script]]/../..]
set DSE_PROJECT_DIR "${BASE_DIR}/dse/dse_project"

puts "============================================================"
puts "  Behavioral Simulation: ${SIM_TIME} ns"
puts "============================================================"

open_project ${DSE_PROJECT_DIR}/dse_project.xpr

# Reset et relancer la simulation
launch_simulation -mode behavioral

# Ajouter les signaux de monitoring au waveform
# -- Matmul HLS instances
for {set i 0} {$i < 8} {incr i} {
    catch {
        add_wave /design_1_wrapper/design_1_i/matmul_${i}/ap_start
        add_wave /design_1_wrapper/design_1_i/matmul_${i}/ap_done
        add_wave /design_1_wrapper/design_1_i/matmul_${i}/ap_idle
        add_wave /design_1_wrapper/design_1_i/matmul_${i}/ap_ready
        add_wave /design_1_wrapper/design_1_i/matmul_${i}/interrupt
    }
}

# -- Traffic generators restants (myipAxi4 instances non-remplacées)
for {set i 0} {$i < 8} {incr i} {
    catch {
        add_wave /design_1_wrapper/design_1_i/myipAxi4_${i}/inst/TXN_DONE
        add_wave /design_1_wrapper/design_1_i/myipAxi4_${i}/inst/ERROR
    }
}

# -- Crossbar AXI control signals (contention monitoring)
foreach port {S00 S01 S02 S03 S04 S05 S06 S07} {
    catch {
        add_wave /design_1_wrapper/design_1_i/axi_crossbar_0/${port}_AXI_AWREADY
        add_wave /design_1_wrapper/design_1_i/axi_crossbar_0/${port}_AXI_ARREADY
    }
}

# Lancer la simulation
run ${SIM_TIME}ns

# --- Collecter les résultats de timing ---
set results_fp [open $OUTPUT_CSV w]
puts $results_fp "master_id,type,done,txn_done_time_ns,error"

# Collecter matmul ap_done
for {set i 0} {$i < 8} {incr i} {
    set done_val "N/A"
    set done_time "N/A"
    
    catch {
        set raw [get_value /design_1_wrapper/design_1_i/matmul_${i}/ap_done]
        set done_val $raw
        if {$raw == 1} {
            # current_time returns e.g. "10000 ns"
            set ct [current_time -as ns]
            set done_time $ct
        }
    }
    # Only write if matmul exists
    if {$done_val ne "N/A"} {
        puts $results_fp "${i},matmul,${done_val},${done_time},0"
    }
}

# Collecter myipAxi4 TXN_DONE
for {set i 0} {$i < 8} {incr i} {
    set done_val "N/A"
    set done_time "N/A"
    set err_val "0"
    
    catch {
        set raw [get_value /design_1_wrapper/design_1_i/myipAxi4_${i}/inst/TXN_DONE]
        set done_val $raw
        if {$raw == 1} {
            set done_time [current_time -as ns]
        }
        set err_val [get_value /design_1_wrapper/design_1_i/myipAxi4_${i}/inst/ERROR]
    }
    if {$done_val ne "N/A"} {
        puts $results_fp "${i},traffic_gen,${done_val},${done_time},${err_val}"
    }
}

close $results_fp
puts "  Résultats de simulation sauvés dans: $OUTPUT_CSV"

close_sim
close_project
