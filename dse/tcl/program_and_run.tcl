###############################################################################
# program_and_run.tcl
# Program the ZedBoard FPGA and run the application via JTAG (XSDB)
#
# Usage: xsdb program_and_run.tcl <bit_file> <elf_file> <hw_platform_dir>
#
# Arguments:
#   bit_file         Path to the .bit bitstream file
#   elf_file         Path to the .elf application binary
#   hw_platform_dir  Path to SDK hw_platform folder (contains ps7_init.tcl)
#
# The UART output must be captured separately (e.g., by pyserial).
# This script programs the FPGA, initializes PS7, downloads the ELF,
# starts execution, waits briefly, then disconnects.
###############################################################################

if {[llength $argv] < 3} {
    puts "ERROR: Usage: xsdb program_and_run.tcl <bit_file> <elf_file> <hw_platform_dir>"
    exit 1
}

set BIT_FILE  [file normalize [lindex $argv 0]]
set ELF_FILE  [file normalize [lindex $argv 1]]
set HW_DIR    [file normalize [lindex $argv 2]]

set PS7_INIT "${HW_DIR}/ps7_init.tcl"

puts "============================================================"
puts "  XSDB Program & Run"
puts "  Bitstream: $BIT_FILE"
puts "  ELF:       $ELF_FILE"
puts "  HW Dir:    $HW_DIR"
puts "============================================================"

# Validate inputs
if {![file exists $BIT_FILE]} {
    puts "ERROR: Bitstream not found: $BIT_FILE"; exit 1
}
if {![file exists $ELF_FILE]} {
    puts "ERROR: ELF not found: $ELF_FILE"; exit 1
}
if {![file exists $PS7_INIT]} {
    puts "ERROR: ps7_init.tcl not found: $PS7_INIT"; exit 1
}

# ---- Connect to JTAG ----
puts "  Connecting to JTAG..."
connect

# Print available targets for debug
puts "  Available targets:"
puts [targets]

# ---- System reset ----
puts "  System reset..."
# Select APU for system reset
targets -set -nocase -filter {name =~ "*APU*"}
rst -system
after 1000

# ---- Program FPGA ----
puts "  Programming FPGA..."
# Target the PL (programmable logic)
targets -set -nocase -filter {name =~ "*xc7z*" || name =~ "*PL*"}
fpga $BIT_FILE
after 2000
puts "  FPGA programmed."

# ---- Initialize PS ----
puts "  Initializing PS7..."
# Target ARM Cortex-A9 core 0
targets -set -nocase -filter {name =~ "*A9*#0" || name =~ "*ARM*#0"}

source $PS7_INIT
ps7_init
after 500
ps7_post_config
after 500
puts "  PS7 initialized."

# ---- Download & Run ELF ----
puts "  Downloading ELF..."
dow $ELF_FILE
after 500

puts "  Starting execution..."
con

# Wait a moment to let the app start and begin UART output.
# The Python UART reader captures output separately.
# We wait here to keep the JTAG connection alive during early execution.
after 5000

puts "  App running. Disconnecting JTAG (app continues autonomously)."
disconnect

puts "============================================================"
puts "  Done. UART output captured by DSE Python script."
puts "============================================================"
exit 0
