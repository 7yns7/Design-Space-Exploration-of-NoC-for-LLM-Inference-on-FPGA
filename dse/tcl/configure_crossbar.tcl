###############################################################################
# configure_crossbar.tcl
# Configure les paramètres du NoC (AXI Crossbar ou SmartConnect)
# Appelé par le DSE Python avec des arguments TCL
#
# Topologies supportées:
#   flat:         1x AXI Crossbar 8x8
#   shared_sc:    1x SmartConnect 8x8 (auto-config, peu de params)
#   hierarchical: 2x SmartConnect groupés -> 1x Crossbar 3x8
#
# Paramètres configurables du crossbar xilinx.com:ip:axi_crossbar:2.1 :
#   - STRATEGY: 0=SHARED, 1=CROSSBAR_LITE, 2=CROSSBAR (full)
#   - R_REGISTER: pipeline sur read  (0=BYPASS, 1=FWD, 7=FWD_REV, 8=FULL)
#   - W_REGISTER: pipeline sur write (0=BYPASS, 1=FWD, 7=FWD_REV, 8=FULL)
#   - S0x_WRITE_ACCEPTANCE / S0x_READ_ACCEPTANCE
#   - M0x_WRITE_ISSUING / M0x_READ_ISSUING
#   - DATA_WIDTH
#
# Usage: vivado -mode batch -source configure_crossbar.tcl \
#   -tclargs strategy r_register w_register \
#            write_acceptance read_acceptance \
#            write_issuing read_issuing data_width \
#            clock_period topology
###############################################################################

# Parse arguments
set STRATEGY        [lindex $argv 0]
set R_REGISTER      [lindex $argv 1]
set W_REGISTER      [lindex $argv 2]
set WRITE_ACCEPT    [lindex $argv 3]
set READ_ACCEPT     [lindex $argv 4]
set WRITE_ISSUING   [lindex $argv 5]
set READ_ISSUING    [lindex $argv 6]
set DATA_WIDTH      [lindex $argv 7]
set CLK_PERIOD      [lindex $argv 8]
set TOPOLOGY        [expr {[llength $argv] > 9 ? [lindex $argv 9] : "flat"}]

set BASE_DIR [file normalize [file dirname [info script]]/../..]
set DSE_PROJECT_DIR "${BASE_DIR}/dse/dse_project"

puts "============================================================"
puts "  Configuring NoC (topology=$TOPOLOGY)"
puts "  STRATEGY=$STRATEGY R_REG=$R_REGISTER W_REG=$W_REGISTER"
puts "  WR_ACCEPT=$WRITE_ACCEPT RD_ACCEPT=$READ_ACCEPT"
puts "  WR_ISSUE=$WRITE_ISSUING RD_ISSUE=$READ_ISSUING"
puts "  DATA_WIDTH=$DATA_WIDTH CLK_PERIOD=$CLK_PERIOD ns"
puts "============================================================"

# Ouvrir le projet DSE (cree par create_design.tcl)
open_project ${DSE_PROJECT_DIR}/dse_project.xpr
open_bd_design [get_files design_1.bd]
set bd_list [get_bd_designs]
if {[llength $bd_list] == 0} {
    puts "ERREUR: aucun BD ouvert"
    close_project
    exit 1
}

puts "  BD cells:"
foreach c [get_bd_cells -hier] {
    catch { puts "    $c -> [get_property VLNV $c]" }
}

proc dse_try_set {cell prop value} {
    if {[llength $cell] == 0} {
        puts "  WARN: empty cell for $prop"
        return
    }
    if {[lsearch -exact [list_property $cell] $prop] != -1} {
        catch { set_property $prop $value $cell }
    } else {
        puts "  WARN: $prop not supported on $cell"
    }
}

# =====================================================================
# Configure selon la topologie
# =====================================================================

if {$TOPOLOGY eq "shared_sc"} {
    # --- SmartConnect 8x8: peu de paramètres configurables ---
    set noc_cell [get_bd_cells -hier -quiet noc_smartconnect]
    if {[llength $noc_cell] == 0} {
        puts "ERREUR: noc_smartconnect introuvable dans le BD"
        close_bd_design [current_bd_design]
        close_project
        exit 1
    }
    puts "  SmartConnect topology: no strategy/register params to set"

} else {
    # --- flat ou hierarchical: configurer l'AXI Crossbar ---
    set xbar [get_bd_cells -hier -quiet axi_crossbar_0]
    if {[llength $xbar] == 0} {
        set xbar [get_bd_cells -hier -quiet -filter {VLNV =~ "xilinx.com:ip:axi_crossbar:*"}]
    }
    if {[llength $xbar] == 0} {
        puts "ERREUR: axi_crossbar introuvable dans le BD"
        close_bd_design [current_bd_design]
        close_project
        exit 1
    }

    # Stratégie d'arbitrage
    dse_try_set $xbar CONFIG.STRATEGY $STRATEGY

    # Pipeline registers
    dse_try_set $xbar CONFIG.R_REGISTER $R_REGISTER
    dse_try_set $xbar CONFIG.W_REGISTER $W_REGISTER

    # Nombre de SI ports dépend de la topologie
    if {$TOPOLOGY eq "hierarchical"} {
        set NUM_SI 3
    } else {
        set NUM_SI 8
    }

    # Outstanding transactions par slave port
    for {set i 0} {$i < $NUM_SI} {incr i} {
        set port_idx [format "%02d" $i]
        catch {
            if {$TOPOLOGY eq "flat" && $i == 7} {
                # S07 = PS ARM: besoins différents
                set_property CONFIG.S${port_idx}_WRITE_ACCEPTANCE [expr {$WRITE_ACCEPT * 2}] $xbar
                set_property CONFIG.S${port_idx}_READ_ACCEPTANCE  [expr {$READ_ACCEPT * 2}]  $xbar
            } elseif {$TOPOLOGY eq "hierarchical" && $i == 2} {
                # S02 = PS ARM dans hierarchical
                set_property CONFIG.S${port_idx}_WRITE_ACCEPTANCE [expr {$WRITE_ACCEPT * 2}] $xbar
                set_property CONFIG.S${port_idx}_READ_ACCEPTANCE  [expr {$READ_ACCEPT * 2}]  $xbar
            } else {
                set_property CONFIG.S${port_idx}_WRITE_ACCEPTANCE $WRITE_ACCEPT $xbar
                set_property CONFIG.S${port_idx}_READ_ACCEPTANCE  $READ_ACCEPT  $xbar
            }
        }
    }

    # Outstanding transactions par master port (côté BRAMs)
    for {set i 0} {$i < 8} {incr i} {
        set port_idx [format "%02d" $i]
        catch {
            set_property CONFIG.M${port_idx}_WRITE_ISSUING $WRITE_ISSUING $xbar
            set_property CONFIG.M${port_idx}_READ_ISSUING  $READ_ISSUING  $xbar
        }
    }

    # Data width
    dse_try_set $xbar CONFIG.DATA_WIDTH $DATA_WIDTH
}

# --- Mettre a jour la frequence FCLK_CLK0 (commun à toutes topologies) ---
set freq_mhz [expr {1000.0 / $CLK_PERIOD}]
set_property CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ $freq_mhz [get_bd_cells zynq_ps]
puts "  FCLK_CLK0: ${freq_mhz} MHz (period ${CLK_PERIOD} ns)"

# Valider et sauver
validate_bd_design
save_bd_design

puts "  Configuration NoC terminée (topology=$TOPOLOGY)."
close_bd_design [current_bd_design]
close_project
