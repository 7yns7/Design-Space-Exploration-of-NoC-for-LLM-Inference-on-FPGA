###############################################################################
# create_design.tcl
# Creates a fresh Vivado 2019.1 project with the NoC 8x8 block design.
# This avoids version compatibility issues with the original 2020.2 project.
#
# Architecture:
#   S00..S(N_MB-1):     MicroBlaze masters
#   S(N_MB)..S(N_MB+N_MM-1): matmul_hls masters (via SmartConnect 3:1)
#   S07:                Zynq PS ARM Cortex-A9 (master)
#   M00..M07:            axi_bram_ctrl + blk_mem_gen (8 BRAMs)
#   PS AXI-Lite:         ps_axi_periph -> matmul_* /s_axi_control
#
# Usage: vivado -mode batch -source create_design.tcl \
#   -tclargs <num_matmul> <num_microblaze> <icache_kb> <dcache_kb> <fpu> <barrel> <topology> [matmul_ip_dir] [bram_kb]
###############################################################################

set BASE_DIR [file normalize [file dirname [info script]]/../..]
set DSE_PROJECT_DIR "${BASE_DIR}/dse/dse_project"
set DEFAULT_MATMUL_IP_DIR "${BASE_DIR}/matmul_hls/solution1/impl/ip"
set MYIP_REPO "${BASE_DIR}/ip_repo"

set NUM_MATMUL [expr {[llength $argv] > 0 ? [lindex $argv 0] : 2}]
set NUM_MB     [expr {[llength $argv] > 1 ? [lindex $argv 1] : 1}]
set MB_ICACHE_KB [expr {[llength $argv] > 2 ? [lindex $argv 2] : 4}]
set MB_DCACHE_KB [expr {[llength $argv] > 3 ? [lindex $argv 3] : 4}]
set MB_USE_FPU   [expr {[llength $argv] > 4 ? [lindex $argv 4] : 0}]
set MB_USE_BARREL [expr {[llength $argv] > 5 ? [lindex $argv 5] : 1}]
set TOPOLOGY [expr {[llength $argv] > 6 ? [lindex $argv 6] : "flat"}]
set MATMUL_IP_DIR [expr {[llength $argv] > 7 ? [file normalize [lindex $argv 7]] : $DEFAULT_MATMUL_IP_DIR}]
set BRAM_KB [expr {[llength $argv] > 8 ? [lindex $argv 8] : 8}]

if {![regexp {^[0-9]+$} $BRAM_KB] || $BRAM_KB < 8} {
    puts "ERREUR: BRAM_KB invalide: $BRAM_KB (attendu entier >= 8)"
    exit 1
}
set BRAM_DEPTH_WORDS [expr {$BRAM_KB * 1024 / 4}]

if {![file isdirectory $MATMUL_IP_DIR]} {
    puts "ERREUR: MATMUL_IP_DIR introuvable: $MATMUL_IP_DIR"
    exit 1
}

set TOTAL_MASTERS [expr {$NUM_MATMUL + $NUM_MB}]
if {$TOTAL_MASTERS > 7} {
    puts "ERREUR: max 7 masters (S07 reserve au PS ARM)"
    set TOTAL_MASTERS 7
    set NUM_MATMUL [expr {$TOTAL_MASTERS - $NUM_MB}]
    if {$NUM_MATMUL < 0} { set NUM_MATMUL 0 }
}

puts "============================================================"
puts "  Creation projet DSE"
puts "  Topology: $TOPOLOGY"
puts "  S00..S[expr {$NUM_MB-1}]: MicroBlaze"
puts "  S${NUM_MB}..S[expr {$NUM_MB + $NUM_MATMUL - 1}]: matmul_hls"
puts "  S07: Zynq PS ARM"
puts "  MicroBlaze: ICACHE=${MB_ICACHE_KB}KB DCACHE=${MB_DCACHE_KB}KB FPU=${MB_USE_FPU} BARREL=${MB_USE_BARREL}"
puts "  BRAM per bank: ${BRAM_KB}KB (${BRAM_DEPTH_WORDS} words x 32-bit)"
puts "  MATMUL_IP_DIR: $MATMUL_IP_DIR"
puts "============================================================"

# =================================================================
# ETAPE 1: Creer un projet Vivado frais (format natif 2019.1)
# =================================================================
puts "\n--- Etape 1: Creation projet ---"

create_project -force dse_project ${DSE_PROJECT_DIR} -part xc7z020clg484-1
set_property board_part em.avnet.com:zed:part0:1.3 [current_project]
set_property target_language VHDL [current_project]

# Ajouter les repos IP
set_property ip_repo_paths [list ${MYIP_REPO} ${MATMUL_IP_DIR}] [current_project]
update_ip_catalog

# Resolve matmul VLNV dynamically (supports both custom and HLS-exported vendor names).
set MATMUL_VLNV "ensta:hls:matmul:1.0"
if {[llength [get_ipdefs -all $MATMUL_VLNV]] == 0} {
    set matmul_defs [get_ipdefs -all *:hls:matmul:*]
    if {[llength $matmul_defs] > 0} {
        set MATMUL_VLNV [lindex $matmul_defs 0]
        puts "  INFO: fallback matmul VLNV = $MATMUL_VLNV"
    } else {
        puts "ERREUR: IP matmul introuvable dans les repos (${MATMUL_IP_DIR})"
        exit 1
    }
}

puts "  Projet cree: ${DSE_PROJECT_DIR}"

# =================================================================
# ETAPE 2: Creer le Block Design
# =================================================================
puts "\n--- Etape 2: Block Design ---"

create_bd_design "design_1"

# =================================================================
# ETAPE 3: Zynq Processing System (ARM Cortex-A9)
# =================================================================
puts "\n--- Etape 3: Zynq PS ---"

create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 zynq_ps
set_property -dict [list \
    CONFIG.preset {ZedBoard} \
    CONFIG.PCW_USE_M_AXI_GP0 {1} \
    CONFIG.PCW_USE_S_AXI_HP0 {0} \
    CONFIG.PCW_USE_FABRIC_INTERRUPT {1} \
    CONFIG.PCW_IRQ_F2P_INTR {1} \
    CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {100} \
] [get_bd_cells zynq_ps]

# Processor System Reset
create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 ps_reset
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ps_reset/slowest_sync_clk]
connect_bd_net [get_bd_pins zynq_ps/FCLK_RESET0_N] [get_bd_pins ps_reset/ext_reset_in]

puts "  zynq_ps + ps_reset crees"

# =================================================================
# ETAPE 4: NoC Interconnect (topology-dependent)
# =================================================================
puts "\n--- Etape 4: NoC Interconnect (topology=$TOPOLOGY) ---"

if {$TOPOLOGY eq "flat"} {
    # ---- FLAT: Single AXI Crossbar 8x8 ----
    create_bd_cell -type ip -vlnv xilinx.com:ip:axi_crossbar:2.1 axi_crossbar_0
    set_property -dict [list \
        CONFIG.NUM_SI {8} \
        CONFIG.NUM_MI {8} \
        CONFIG.STRATEGY {2} \
    ] [get_bd_cells axi_crossbar_0]
    catch { set_property CONFIG.R_REGISTER {1} [get_bd_cells axi_crossbar_0] }
    catch { set_property CONFIG.W_REGISTER {1} [get_bd_cells axi_crossbar_0] }
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins axi_crossbar_0/aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins axi_crossbar_0/aresetn]

    set CENTRAL_CELL "axi_crossbar_0"
    set PS_PORT      "S07_AXI"
    set MB_CELL      "axi_crossbar_0"
    set MB_PORT_BASE 0
    set MM_CELL      "axi_crossbar_0"
    set MM_PORT_BASE $NUM_MB
    puts "  flat: AXI Crossbar 8x8"

} elseif {$TOPOLOGY eq "shared_sc"} {
    # ---- SHARED_SC: Single AXI SmartConnect 8x8 ----
    create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 noc_smartconnect
    set_property -dict [list \
        CONFIG.NUM_SI {8} \
        CONFIG.NUM_MI {8} \
    ] [get_bd_cells noc_smartconnect]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins noc_smartconnect/aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins noc_smartconnect/aresetn]

    set CENTRAL_CELL "noc_smartconnect"
    set PS_PORT      "S07_AXI"
    set MB_CELL      "noc_smartconnect"
    set MB_PORT_BASE 0
    set MM_CELL      "noc_smartconnect"
    set MM_PORT_BASE $NUM_MB
    puts "  shared_sc: AXI SmartConnect 8x8"

} elseif {$TOPOLOGY eq "hierarchical"} {
    # ---- HIERARCHICAL: Group SmartConnects -> small Crossbar 3x8 ----
    # group_mb_sc: merges all MicroBlaze outputs
    create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 group_mb_sc
    set_property -dict [list CONFIG.NUM_SI $NUM_MB CONFIG.NUM_MI {1}] [get_bd_cells group_mb_sc]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins group_mb_sc/aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins group_mb_sc/aresetn]

    # group_mm_sc: merges all matmul SmartConnect outputs
    create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 group_mm_sc
    set_property -dict [list CONFIG.NUM_SI $NUM_MATMUL CONFIG.NUM_MI {1}] [get_bd_cells group_mm_sc]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins group_mm_sc/aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins group_mm_sc/aresetn]

    # Central crossbar: 3 SI x 8 MI (S00=MB group, S01=MM group, S02=ARM PS)
    create_bd_cell -type ip -vlnv xilinx.com:ip:axi_crossbar:2.1 axi_crossbar_0
    set_property -dict [list \
        CONFIG.NUM_SI {3} \
        CONFIG.NUM_MI {8} \
        CONFIG.STRATEGY {2} \
    ] [get_bd_cells axi_crossbar_0]
    catch { set_property CONFIG.R_REGISTER {1} [get_bd_cells axi_crossbar_0] }
    catch { set_property CONFIG.W_REGISTER {1} [get_bd_cells axi_crossbar_0] }
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins axi_crossbar_0/aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins axi_crossbar_0/aresetn]

    # Group outputs -> crossbar
    connect_bd_intf_net [get_bd_intf_pins group_mb_sc/M00_AXI] \
                        [get_bd_intf_pins axi_crossbar_0/S00_AXI]
    connect_bd_intf_net [get_bd_intf_pins group_mm_sc/M00_AXI] \
                        [get_bd_intf_pins axi_crossbar_0/S01_AXI]

    set CENTRAL_CELL "axi_crossbar_0"
    set PS_PORT      "S02_AXI"
    set MB_CELL      "group_mb_sc"
    set MB_PORT_BASE 0
    set MM_CELL      "group_mm_sc"
    set MM_PORT_BASE 0
    puts "  hierarchical: 2x SmartConnect -> AXI Crossbar 3x8"

} else {
    puts "ERREUR: topologie inconnue: $TOPOLOGY"
    exit 1
}

# =================================================================
# ETAPE 5: 8 BRAMs (master side du crossbar)
# =================================================================
puts "\n--- Etape 5: 8 BRAMs ---"

for {set i 0} {$i < 8} {incr i} {
    set bctrl "axi_bram_ctrl_${i}"
    set bmem "blk_mem_gen_${i}"
    
    create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 $bctrl
    set_property -dict [list \
        CONFIG.SINGLE_PORT_BRAM {1} \
        CONFIG.DATA_WIDTH {32} \
        CONFIG.MEM_DEPTH $BRAM_DEPTH_WORDS \
    ] [get_bd_cells $bctrl]
    
    create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 $bmem
    set_property -dict [list \
        CONFIG.use_bram_block {BRAM_Controller} \
        CONFIG.Memory_Type {True_Dual_Port_RAM} \
        CONFIG.Write_Width_A {32} \
        CONFIG.Write_Depth_A $BRAM_DEPTH_WORDS \
        CONFIG.Read_Width_A {32} \
    ] [get_bd_cells $bmem]
    
    # Crossbar master -> BRAM controller
    set mi_port [format "M%02d_AXI" $i]
    connect_bd_intf_net [get_bd_intf_pins ${CENTRAL_CELL}/${mi_port}] \
                        [get_bd_intf_pins ${bctrl}/S_AXI]
    
    # BRAM controller -> Block RAM
    connect_bd_intf_net [get_bd_intf_pins ${bctrl}/BRAM_PORTA] \
                        [get_bd_intf_pins ${bmem}/BRAM_PORTA]
    
    # Clock and reset
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ${bctrl}/s_axi_aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins ${bctrl}/s_axi_aresetn]
    
    puts "  axi_crossbar_0/${mi_port} -> ${bctrl} -> ${bmem}"
}

# =================================================================
# ETAPE 6: PS AXI Interconnect
# =================================================================
puts "\n--- Etape 6: PS AXI Interconnect ---"

# M00: crossbar S07,  M01..MN: matmul control ports
set NUM_PS_MI [expr {1 + $NUM_MATMUL}]

create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 ps_axi_periph
set_property -dict [list \
    CONFIG.NUM_MI $NUM_PS_MI \
    CONFIG.NUM_SI {1} \
] [get_bd_cells ps_axi_periph]

# PS M_AXI_GP0 -> periph
connect_bd_intf_net [get_bd_intf_pins zynq_ps/M_AXI_GP0] \
                    [get_bd_intf_pins ps_axi_periph/S00_AXI]

# Periph M00 -> central interconnect (PS accede aux BRAMs via le NoC)
connect_bd_intf_net [get_bd_intf_pins ps_axi_periph/M00_AXI] \
                    [get_bd_intf_pins ${CENTRAL_CELL}/${PS_PORT}]

# Clocks for PS interconnect
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ps_axi_periph/ACLK]
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ps_axi_periph/S00_ACLK]
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ps_axi_periph/M00_ACLK]
connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins zynq_ps/M_AXI_GP0_ACLK]

# Resets
connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins ps_axi_periph/ARESETN]
connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins ps_axi_periph/S00_ARESETN]
connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins ps_axi_periph/M00_ARESETN]

puts "  PS -> ps_axi_periph -> ${CENTRAL_CELL}/${PS_PORT}"

# =================================================================
# ETAPE 7: MicroBlaze masters (S00..S[NUM_MB-1])
# =================================================================
puts "\n--- Etape 7: $NUM_MB MicroBlaze ---"

set MB_ICACHE_BYTES [expr {$MB_ICACHE_KB * 1024}]
set MB_DCACHE_BYTES [expr {$MB_DCACHE_KB * 1024}]
set MB_USE_ICACHE [expr {$MB_ICACHE_KB > 0 ? 1 : 0}]
set MB_USE_DCACHE [expr {$MB_DCACHE_KB > 0 ? 1 : 0}]

for {set i 0} {$i < $NUM_MB} {incr i} {
    set mb "microblaze_${i}"
    set mb_sc "mb_sc_${i}"

    # --- Create MicroBlaze ---
    create_bd_cell -type ip -vlnv xilinx.com:ip:microblaze:11.0 $mb

    # Configure MicroBlaze step by step (property availability depends on order)
    # 1) Enable caches first (this makes cache-size + AXI port properties appear)
    set mb_cell [get_bd_cells $mb]
    if {$MB_USE_ICACHE} {
        catch { set_property CONFIG.C_USE_ICACHE 1 $mb_cell }
        catch { set_property CONFIG.C_ICACHE_SIZE $MB_ICACHE_BYTES $mb_cell }
    }
    if {$MB_USE_DCACHE} {
        catch { set_property CONFIG.C_USE_DCACHE 1 $mb_cell }
        catch { set_property CONFIG.C_DCACHE_SIZE $MB_DCACHE_BYTES $mb_cell }
    }
    # 2) Feature flags (these always exist)
    catch { set_property CONFIG.C_USE_BARREL $MB_USE_BARREL $mb_cell }
    catch { set_property CONFIG.C_USE_FPU $MB_USE_FPU $mb_cell }

    # --- LMB Local Memory (mandatory for MicroBlaze boot at address 0x0) ---
    set ilmb      "mb${i}_ilmb"
    set dlmb      "mb${i}_dlmb"
    set ilmb_ctrl "mb${i}_ilmb_ctrl"
    set dlmb_ctrl "mb${i}_dlmb_ctrl"
    set lmem      "mb${i}_local_mem"

    create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_v10:3.0 $ilmb
    create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_v10:3.0 $dlmb
    create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_bram_if_cntlr:4.0 $ilmb_ctrl
    create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_bram_if_cntlr:4.0 $dlmb_ctrl
    create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 $lmem
    set_property -dict [list \
        CONFIG.use_bram_block {BRAM_Controller} \
        CONFIG.Memory_Type {True_Dual_Port_RAM} \
    ] [get_bd_cells $lmem]

    # MicroBlaze LMB interfaces -> LMB buses
    connect_bd_intf_net [get_bd_intf_pins ${mb}/ILMB] [get_bd_intf_pins ${ilmb}/LMB_M]
    connect_bd_intf_net [get_bd_intf_pins ${mb}/DLMB] [get_bd_intf_pins ${dlmb}/LMB_M]
    # LMB buses -> BRAM controllers
    connect_bd_intf_net [get_bd_intf_pins ${ilmb}/LMB_Sl_0] [get_bd_intf_pins ${ilmb_ctrl}/SLMB]
    connect_bd_intf_net [get_bd_intf_pins ${dlmb}/LMB_Sl_0] [get_bd_intf_pins ${dlmb_ctrl}/SLMB]
    # BRAM controllers -> shared Block RAM
    connect_bd_intf_net [get_bd_intf_pins ${ilmb_ctrl}/BRAM_PORT] [get_bd_intf_pins ${lmem}/BRAM_PORTA]
    connect_bd_intf_net [get_bd_intf_pins ${dlmb_ctrl}/BRAM_PORT] [get_bd_intf_pins ${lmem}/BRAM_PORTB]

    # LMB clocks and resets
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ${ilmb}/LMB_Clk]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ${dlmb}/LMB_Clk]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ${ilmb_ctrl}/LMB_Clk]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ${dlmb_ctrl}/LMB_Clk]
    connect_bd_net [get_bd_pins ps_reset/bus_struct_reset] [get_bd_pins ${ilmb}/SYS_Rst]
    connect_bd_net [get_bd_pins ps_reset/bus_struct_reset] [get_bd_pins ${dlmb}/SYS_Rst]
    connect_bd_net [get_bd_pins ps_reset/bus_struct_reset] [get_bd_pins ${ilmb_ctrl}/LMB_Rst]
    connect_bd_net [get_bd_pins ps_reset/bus_struct_reset] [get_bd_pins ${dlmb_ctrl}/LMB_Rst]

    puts "  ${mb}: LMB local memory created"

    # --- AXI master ports to crossbar (for shared BRAM access via NoC) ---
    set mb_axi_masters [list]
    foreach port_name {M_AXI_IC M_AXI_DC M_AXI_DP} {
        set pin [get_bd_intf_pins -quiet ${mb}/${port_name}]
        if {[llength $pin] > 0} {
            lappend mb_axi_masters $pin
            puts "    ${mb}: AXI port ${port_name} detected"
        }
    }

    set num_si [llength $mb_axi_masters]
    if {$num_si == 0} {
        puts "  ERREUR: ${mb} has no AXI master ports (need icache or dcache > 0)"
        puts "  Aborting design creation."
        close_bd_design [current_bd_design]
        close_project
        exit 1
    }

    # SmartConnect: AXI cache/data masters -> crossbar
    create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 $mb_sc
    set_property -dict [list CONFIG.NUM_SI $num_si CONFIG.NUM_MI {1}] [get_bd_cells $mb_sc]

    set si_idx 0
    foreach master_pin $mb_axi_masters {
        set si_port [format "S%02d_AXI" $si_idx]
        connect_bd_intf_net $master_pin [get_bd_intf_pins ${mb_sc}/${si_port}]
        incr si_idx
    }

    # SmartConnect -> target NoC port
    set mb_target_port [format "S%02d_AXI" [expr {$i + $MB_PORT_BASE}]]
    connect_bd_intf_net [get_bd_intf_pins ${mb_sc}/M00_AXI] \
                        [get_bd_intf_pins ${MB_CELL}/${mb_target_port}]

    # MicroBlaze clock and reset
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ${mb}/Clk]
    connect_bd_net [get_bd_pins ps_reset/mb_reset] [get_bd_pins ${mb}/Reset]

    # SmartConnect clock and reset
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ${mb_sc}/aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins ${mb_sc}/aresetn]

    puts "  ${mb}: ${num_si} AXI masters -> ${mb_sc} -> ${MB_CELL}/${mb_target_port}"
}

# =================================================================
# ETAPE 8: Matmul HLS instances (after MicroBlaze ports)
# =================================================================
puts "\n--- Etape 8: $NUM_MATMUL matmul_hls ---"

for {set i 0} {$i < $NUM_MATMUL} {incr i} {
    set mi "matmul_${i}"
    set sc "merge_${i}"

    # Create matmul IP
    create_bd_cell -type ip -vlnv $MATMUL_VLNV $mi

    # Create SmartConnect 3:1 merge (gmem0/1/2 -> 1 crossbar port)
    create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 $sc
    set_property -dict [list CONFIG.NUM_SI {3} CONFIG.NUM_MI {1}] [get_bd_cells $sc]

    # Connect gmem ports to SmartConnect
    connect_bd_intf_net [get_bd_intf_pins ${mi}/m_axi_gmem0] [get_bd_intf_pins ${sc}/S00_AXI]
    connect_bd_intf_net [get_bd_intf_pins ${mi}/m_axi_gmem1] [get_bd_intf_pins ${sc}/S01_AXI]
    connect_bd_intf_net [get_bd_intf_pins ${mi}/m_axi_gmem2] [get_bd_intf_pins ${sc}/S02_AXI]

    # SmartConnect -> target NoC port
    set mm_target_port [format "S%02d_AXI" [expr {$i + $MM_PORT_BASE}]]
    connect_bd_intf_net [get_bd_intf_pins ${sc}/M00_AXI] \
                        [get_bd_intf_pins ${MM_CELL}/${mm_target_port}]

    # Control port: PS -> ps_axi_periph/M0(i+1) -> matmul/s_axi_control
    set periph_mi [format "M%02d_AXI" [expr {$i + 1}]]
    connect_bd_intf_net [get_bd_intf_pins ps_axi_periph/${periph_mi}] \
                        [get_bd_intf_pins ${mi}/s_axi_control]

    # Clocks
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ${mi}/ap_clk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins ${mi}/ap_rst_n]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ${sc}/aclk]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins ${sc}/aresetn]

    # Periph MI clocks (axi_interconnect has per-MI clock/reset pins)
    set mi_aclk [format "M%02d_ACLK" [expr {$i + 1}]]
    set mi_arst [format "M%02d_ARESETN" [expr {$i + 1}]]
    connect_bd_net [get_bd_pins zynq_ps/FCLK_CLK0] [get_bd_pins ps_axi_periph/${mi_aclk}]
    connect_bd_net [get_bd_pins ps_reset/peripheral_aresetn] [get_bd_pins ps_axi_periph/${mi_arst}]

    puts "  ${mi} -> ${sc} -> ${MM_CELL}/${mm_target_port}"
    puts "  PS -> ps_axi_periph/${periph_mi} -> ${mi}/s_axi_control"
}

# =================================================================
# ETAPE 9: Interrupts
# =================================================================
if {$NUM_MATMUL > 0} {
    puts "\n--- Etape 9: Interrupts ---"

    create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 irq_concat
    set_property CONFIG.NUM_PORTS $NUM_MATMUL [get_bd_cells irq_concat]

    for {set i 0} {$i < $NUM_MATMUL} {incr i} {
        connect_bd_net [get_bd_pins matmul_${i}/interrupt] [get_bd_pins irq_concat/In${i}]
    }

    connect_bd_net [get_bd_pins irq_concat/dout] [get_bd_pins zynq_ps/IRQ_F2P]
    puts "  $NUM_MATMUL interrupts -> irq_concat -> zynq_ps/IRQ_F2P"
}

# =================================================================
# ETAPE 10: Address mapping + Validation
# =================================================================
puts "\n--- Etape 10: Addresses + Validation ---"

assign_bd_address
regenerate_bd_layout
validate_bd_design
save_bd_design

# Generate HDL wrapper
set wrapper_path "${DSE_PROJECT_DIR}/dse_project.srcs/sources_1/bd/design_1/hdl"
make_wrapper -files [get_files design_1.bd] -top
add_files -norecurse [glob ${wrapper_path}/*.vhd]

puts "\n============================================================"
puts "  Projet DSE cree avec succes!"
puts "  - $NUM_MB MicroBlaze sur S00..S[expr {$NUM_MB-1}]"
puts "  - $NUM_MATMUL matmul_hls sur S${NUM_MB}..S[expr {$NUM_MB + $NUM_MATMUL - 1}]"
puts "  - Zynq PS ARM sur S07"
puts "============================================================"

close_bd_design [current_bd_design]
close_project
