###############################################################################
# integrate_matmul.tcl
# Intègre le Zynq PS (ARM Cortex-A9) + matmul_hls dans le BD NoC 8x8
#
# Architecture après intégration:
#
#   Zynq PS ARM Cortex-A9
#     ├── M_AXI_GP0 ──► ps_axi_periph (AXI Interconnect)
#     │                   ├── M00 ──► axi_crossbar_0/S07_AXI  (accès BRAMs via NoC)
#     │                   ├── M01 ──► matmul_0/s_axi_control   (contrôle matmul 0)
#     │                   ├── M02 ──► matmul_1/s_axi_control   (contrôle matmul 1)
#     │                   └── ...
#     └── FCLK_CLK0 ──► PL clock (remplace le PL clock externe)
#
#   matmul_0
#     ├── m_axi_gmem0 ──► merge_0 (SmartConnect) ──► axi_crossbar_0/S00_AXI
#     ├── m_axi_gmem1 ──┘
#     └── m_axi_gmem2 ──┘
#
#   matmul_1 ... (idem sur S01, S02...)
#
#   myipAxi4_N (traffic gen restants sur S02..S06)
#
#   axi_crossbar_0/S07_AXI = réservé pour le PS ARM
#
# Usage: vivado -mode batch -source integrate_matmul.tcl -tclargs <num_matmul>
#        num_matmul: 1-6 (max 6, car S07 réservé au PS)
###############################################################################

set BASE_DIR [file normalize [file dirname [info script]]/../..]
set PROJECT_DIR "${BASE_DIR}/project_1"
set MATMUL_IP_DIR "${BASE_DIR}/matmul_hls/solution1/impl/ip"

# Nombre de matmul à instancier (max 6, S07 réservé au PS)
set NUM_MATMUL [expr {[llength $argv] > 0 ? [lindex $argv 0] : 2}]
if {$NUM_MATMUL > 6} {
    puts "ERREUR: max 6 matmul (S07 réservé au PS ARM)"
    set NUM_MATMUL 6
}

puts "============================================================"
puts "  Intégration NoC 8x8 + Zynq PS + $NUM_MATMUL matmul_hls"
puts "============================================================"
puts "  S00..S[expr {$NUM_MATMUL-1}]  -> matmul_hls (via SmartConnect)"
puts "  S${NUM_MATMUL}..S06           -> myipAxi4 (traffic gen)"
puts "  S07                           -> Zynq PS ARM Cortex-A9"
puts "============================================================"

# ─── Vivado 2019.1 compatibility ──────────────────────────────────────────
# The project was created with Vivado 2020.2 (XPR Minor=54).
# Vivado 2019.1 needs Minor<=44 to open it as writable.
proc dse_fix_xpr {xpr_path} {
    if {![file exists $xpr_path]} { return }
    set fp [open $xpr_path r]
    set content [read $fp]
    close $fp
    set modified 0
    if {[regexp {Minor="([0-9]+)"} $content -> cur_minor]} {
        if {$cur_minor > 44} {
            regsub {Minor="[0-9]+"} $content {Minor="44"} content
            set modified 1
        }
    }
    # Remove options unknown to 2019.1
    if {[regsub {\s*<Option Name="DcpsUptoDate"[^/]*/?>} $content {} content]} {
        set modified 1
    }
    if {$modified} {
        set fp [open $xpr_path w]
        puts -nonewline $fp $content
        close $fp
        puts "  \[XPR\] Patched Minor version for Vivado 2019.1"
    }
}

# Suppress version-mismatch messages
set_msg_config -id "IP_Flow 19-5097" -new_severity WARNING
set_msg_config -id "IP_Flow 19-395"  -new_severity WARNING
set_msg_config -id "Project 1-532"   -new_severity WARNING
set_msg_config -id "Project 1-311"   -new_severity WARNING
set_msg_config -id "Project 1-231"   -new_severity WARNING
set_msg_config -id "Project 1-208"   -new_severity WARNING
set_msg_config -id "filemgmt 20-922" -new_severity WARNING
set_msg_config -id "BD 41-1663"      -new_severity WARNING
set_msg_config -id "Common 17-39"    -new_severity WARNING
set_msg_config -id "Project 1-505"   -new_severity WARNING

# Patch XPR version
dse_fix_xpr ${PROJECT_DIR}/project_1.xpr

# Ouvrir le projet
open_project ${PROJECT_DIR}/project_1.xpr

# Ajouter le repo IP HLS
set current_repos [get_property ip_repo_paths [current_project]]
lappend current_repos ${MATMUL_IP_DIR}
set_property ip_repo_paths $current_repos [current_project]
update_ip_catalog

# Ouvrir le BD
open_bd_design [get_files design_1.bd]

# =====================================================================
# ÉTAPE 1: Ajouter le Zynq Processing System (ARM Cortex-A9)
# =====================================================================
puts "\n--- Étape 1: Ajout du Zynq PS ---"

create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 zynq_ps

# Appliquer le preset ZedBoard
set_property -dict [list \
    CONFIG.preset {ZedBoard} \
] [get_bd_cells zynq_ps]

# Activer M_AXI_GP0 (master AXI pour contrôler le PL)
set_property -dict [list \
    CONFIG.PCW_USE_M_AXI_GP0 {1} \
    CONFIG.PCW_USE_S_AXI_HP0 {1} \
    CONFIG.PCW_USE_FABRIC_INTERRUPT {1} \
    CONFIG.PCW_IRQ_F2P_INTR {1} \
    CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {100} \
] [get_bd_cells zynq_ps]

puts "  Créé: zynq_ps (processing_system7)"

# =====================================================================
# ÉTAPE 2: Déconnecter myipAxi4_7 de S07 (réservé au PS)
#          et connecter le PS à la place
# =====================================================================
puts "\n--- Étape 2: Réserver S07 pour le PS ARM ---"

# Déconnecter myipAxi4_7 du crossbar S07
set old_ip7 "myipAxi4_7"
if {[llength [get_bd_cells -quiet $old_ip7]] > 0} {
    # Déconnecter l'interface AXI
    set intf_nets7 [get_bd_intf_nets -of_objects [get_bd_cells $old_ip7]]
    foreach net $intf_nets7 {
        delete_bd_objs $net
    }
    # Déconnecter les scalaires
    set nets7 [get_bd_nets -of_objects [get_bd_cells $old_ip7]]
    foreach net $nets7 {
        catch {
            disconnect_bd_net $net \
                [get_bd_pins -of_objects [get_bd_cells $old_ip7] -filter {DIR == I}]
        }
    }
    # Supprimer myipAxi4_7
    delete_bd_objs [get_bd_cells $old_ip7]
    puts "  Supprimé: $old_ip7 (remplacé par PS ARM sur S07)"
}

# =====================================================================
# ÉTAPE 3: Créer le AXI Interconnect pour le PS
#          PS M_AXI_GP0 -> ps_axi_periph -> {crossbar S07, matmul_N/control}
# =====================================================================
puts "\n--- Étape 3: AXI Interconnect pour le PS ---"

# Nombre de masters: 1 (crossbar) + NUM_MATMUL (control ports)
set NUM_PS_MASTERS [expr {1 + $NUM_MATMUL}]

create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 ps_axi_periph
set_property -dict [list \
    CONFIG.NUM_MI $NUM_PS_MASTERS \
    CONFIG.NUM_SI {1} \
] [get_bd_cells ps_axi_periph]

puts "  Créé: ps_axi_periph (1 SI, $NUM_PS_MASTERS MI)"

# Connecter PS M_AXI_GP0 -> ps_axi_periph S00_AXI
connect_bd_intf_net [get_bd_intf_pins zynq_ps/M_AXI_GP0] \
                    [get_bd_intf_pins ps_axi_periph/S00_AXI]

# Connecter ps_axi_periph M00_AXI -> crossbar S07_AXI
# Le PS accède aux 8 BRAMs via le crossbar NoC
connect_bd_intf_net [get_bd_intf_pins ps_axi_periph/M00_AXI] \
                    [get_bd_intf_pins axi_crossbar_0/S07_AXI]

puts "  PS -> ps_axi_periph/M00 -> axi_crossbar_0/S07_AXI (accès BRAMs)"

# =====================================================================
# ÉTAPE 4: Clock et Reset depuis le PS
# =====================================================================
puts "\n--- Étape 4: Clock/Reset depuis le PS ---"

# Créer un Processor System Reset pour le FCLK_CLK0
create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 ps_reset

# Connecter FCLK_CLK0 du PS comme clock principale PL
# On garde aussi la clock externe pour les traffic gen restants
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
               [get_bd_pins ps_reset/slowest_sync_clk]
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
               [get_bd_pins ps_axi_periph/ACLK]
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
               [get_bd_pins ps_axi_periph/S00_ACLK]
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
               [get_bd_pins zynq_ps/M_AXI_GP0_ACLK]
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
               [get_bd_pins zynq_ps/S_AXI_HP0_ACLK]

# Reset
connect_bd_net [get_bd_pins zynq_ps/FCLK_RESET0_N] \
               [get_bd_pins ps_reset/ext_reset_in]
connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] \
               [get_bd_pins ps_axi_periph/ARESETN]
connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] \
               [get_bd_pins ps_axi_periph/S00_ARESETN]

# Connecter clk et reset du périph interconnect vers le crossbar port S07
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
               [get_bd_pins ps_axi_periph/M00_ACLK]
connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] \
               [get_bd_pins ps_axi_periph/M00_ARESETN]

puts "  FCLK_CLK0 -> ps_axi_periph, ps_reset"

# =====================================================================
# ÉTAPE 5: Remplacer les myipAxi4 par des matmul_hls
# =====================================================================
puts "\n--- Étape 5: Remplacer $NUM_MATMUL myipAxi4 par matmul_hls ---"

# Collect des interrupts pour le concat vers le PS
set interrupt_list {}

for {set i 0} {$i < $NUM_MATMUL} {incr i} {
    set old_ip "myipAxi4_${i}"
    
    if {[llength [get_bd_cells -quiet $old_ip]] == 0} {
        puts "  WARN: $old_ip n'existe pas, skip"
        continue
    }
    
    # Déconnecter les interfaces AXI
    set intf_nets [get_bd_intf_nets -of_objects [get_bd_cells $old_ip]]
    foreach net $intf_nets {
        delete_bd_objs $net
    }
    
    # Déconnecter les signaux scalaires (clk, rst, txn)
    set nets [get_bd_nets -of_objects [get_bd_cells $old_ip]]
    foreach net $nets {
        catch {
            disconnect_bd_net $net \
                [get_bd_pins -of_objects [get_bd_cells $old_ip] -filter {DIR == I}]
        }
    }
    
    # Supprimer l'ancienne IP
    delete_bd_objs [get_bd_cells $old_ip]
    puts "  Supprimé: $old_ip"
    
    # --- Créer le matmul HLS ---
    set new_ip "matmul_${i}"
    create_bd_cell -type ip -vlnv ensta:hls:matmul:1.0 $new_ip
    puts "  Créé: $new_ip"
    
    # --- Créer un SmartConnect pour merger gmem0/1/2 en 1 port crossbar ---
    # Le matmul a 3 ports AXI master (gmem0=lire A, gmem1=lire B, gmem2=écrire C)
    # On les merge en 1 seul port slave du crossbar via un SmartConnect 3:1
    set merge_ip "merge_${i}"
    create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 $merge_ip
    set_property -dict [list \
        CONFIG.NUM_SI {3} \
        CONFIG.NUM_MI {1} \
    ] [get_bd_cells $merge_ip]
    puts "  Créé: $merge_ip (SmartConnect 3:1)"
    
    # Connecter les 3 gmem ports du matmul au SmartConnect
    connect_bd_intf_net [get_bd_intf_pins ${new_ip}/m_axi_gmem0] \
                        [get_bd_intf_pins ${merge_ip}/S00_AXI]
    connect_bd_intf_net [get_bd_intf_pins ${new_ip}/m_axi_gmem1] \
                        [get_bd_intf_pins ${merge_ip}/S01_AXI]
    connect_bd_intf_net [get_bd_intf_pins ${new_ip}/m_axi_gmem2] \
                        [get_bd_intf_pins ${merge_ip}/S02_AXI]
    
    # Connecter le SmartConnect au crossbar slave port
    set xbar_port [format "S%02d_AXI" $i]
    connect_bd_intf_net [get_bd_intf_pins ${merge_ip}/M00_AXI] \
                        [get_bd_intf_pins axi_crossbar_0/${xbar_port}]
    
    puts "  ${new_ip}/gmem0,1,2 -> ${merge_ip} -> axi_crossbar_0/${xbar_port}"
    
    # Connecter le port s_axi_control du matmul au PS via ps_axi_periph
    # M01..M0N sont les ports pour les control registers des matmuls
    set periph_port [format "M%02d_AXI" [expr {$i + 1}]]
    connect_bd_intf_net [get_bd_intf_pins ps_axi_periph/${periph_port}] \
                        [get_bd_intf_pins ${new_ip}/s_axi_control]
    
    puts "  PS -> ps_axi_periph/${periph_port} -> ${new_ip}/s_axi_control"
    
    # Connecter clk et reset au matmul et au merge
    # On utilise FCLK_CLK0 du PS pour tout le monde
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
                   [get_bd_pins ${new_ip}/ap_clk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] \
                   [get_bd_pins ${new_ip}/ap_rst_n]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
                   [get_bd_pins ${merge_ip}/aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] \
                   [get_bd_pins ${merge_ip}/aresetn]
    
    # Clk/rst pour le port ps_axi_periph MI correspondant
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
                   [get_bd_pins ps_axi_periph/${periph_port}_ACLK]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] \
                   [get_bd_pins ps_axi_periph/${periph_port}_ARESETN]
    
    # Collecter l'interrupt pour le PS
    lappend interrupt_list "${new_ip}/interrupt"
}

# =====================================================================
# ÉTAPE 6: Connecter les interrupts matmul au PS
# =====================================================================
if {[llength $interrupt_list] > 0} {
    puts "\n--- Étape 6: Interrupts ($NUM_MATMUL matmul -> PS) ---"
    
    create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 irq_concat
    set_property CONFIG.NUM_PORTS $NUM_MATMUL [get_bd_cells irq_concat]
    
    for {set i 0} {$i < $NUM_MATMUL} {incr i} {
        connect_bd_net [get_bd_pins matmul_${i}/interrupt] \
                       [get_bd_pins irq_concat/In${i}]
    }
    
    connect_bd_net [get_bd_pins irq_concat/dout] \
                   [get_bd_pins zynq_ps/IRQ_F2P]
    
    puts "  matmul_0..${NUM_MATMUL} /interrupt -> irq_concat -> zynq_ps/IRQ_F2P"
}

# =====================================================================
# ÉTAPE 7: Connecter le PS S_AXI_HP0 pour DMA
#          Le matmul peut aussi écrire en DDR via le HP port
# =====================================================================
puts "\n--- Étape 7: HP0 pour accès DDR depuis le PL (optionnel) ---"

# On connecte le premier SmartConnect (merge_0) aussi au HP0
# pour que le matmul puisse lire/écrire en DDR directement
if {$NUM_MATMUL > 0} {
    # Créer un SmartConnect pour agréger les accès DDR
    create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 ddr_merge
    set_property -dict [list \
        CONFIG.NUM_SI $NUM_MATMUL \
        CONFIG.NUM_MI {1} \
    ] [get_bd_cells ddr_merge]
    
    for {set i 0} {$i < $NUM_MATMUL} {incr i} {
        # Chaque SmartConnect merge_i a déjà M00 connecté au crossbar.
        # On ajoute un M01 pour le DDR via ddr_merge.
        set cur_mi [get_property CONFIG.NUM_MI [get_bd_cells merge_${i}]]
        set new_mi [expr {$cur_mi + 1}]
        set_property CONFIG.NUM_MI $new_mi [get_bd_cells merge_${i}]

        # Connecter le nouveau port master (M01) au ddr_merge
        set mi_port [format "M%02d_AXI" $cur_mi]
        set si_port [format "S%02d_AXI" $i]
        connect_bd_intf_net [get_bd_intf_pins merge_${i}/${mi_port}] \
                            [get_bd_intf_pins ddr_merge/${si_port}]

        # SmartConnect uses a single aclk/aresetn (already connected),
        # no per-MI clock pins needed.

        puts "  merge_${i}/${mi_port} -> ddr_merge/${si_port}"
    }
    
    connect_bd_intf_net [get_bd_intf_pins ddr_merge/M00_AXI] \
                        [get_bd_intf_pins zynq_ps/S_AXI_HP0]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] \
                   [get_bd_pins ddr_merge/aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] \
                   [get_bd_pins ddr_merge/aresetn]
    
    puts "  ddr_merge -> zynq_ps/S_AXI_HP0 (accès DDR pour matmul)"
}

# =====================================================================
# ÉTAPE 8: Address mapping
# =====================================================================
puts "\n--- Étape 8: Address mapping ---"

assign_bd_address

# Afficher le mapping
puts "  Address map:"
foreach cell [get_bd_cells -filter {VLNV =~ *matmul*}] {
    puts "    $cell:"
    foreach seg [get_bd_addr_segs -of_objects $cell] {
        puts "      $seg: [get_property OFFSET $seg] range=[get_property RANGE $seg]"
    }
}

# =====================================================================
# ÉTAPE 9: Valider et sauver
# =====================================================================
puts "\n--- Étape 9: Validation ---"

regenerate_bd_layout
validate_bd_design
save_bd_design

# Générer le wrapper HDL
make_wrapper -files [get_files design_1.bd] -top
add_files -norecurse [glob ${PROJECT_DIR}/project_1.srcs/sources_1/bd/design_1/hdl/*.vhd]

puts "\n============================================================"
puts "  Intégration terminée!"
puts "  - Zynq PS ARM Cortex-A9 sur S07_AXI"
puts "  - $NUM_MATMUL matmul_hls sur S00..S[expr {$NUM_MATMUL-1}]"
puts "  - [expr {7 - $NUM_MATMUL}] myipAxi4 restants sur S${NUM_MATMUL}..S06"
puts "  - PS contrôle matmul via s_axi_control (AXI-Lite)"
puts "  - Interrupts matmul connectés au PS (IRQ_F2P)"
puts "============================================================"

close_bd_design [current_bd_design]
close_project
