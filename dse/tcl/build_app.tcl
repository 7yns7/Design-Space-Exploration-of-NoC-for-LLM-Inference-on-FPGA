###############################################################################
# build_app.tcl
# Build a bare-metal app in Xilinx SDK 2019.1 (batch mode via xsct)
#
# Usage: xsct build_app.tcl <hdf_path> <src_dir> <workspace_dir> [tile_size]
#
# Arguments:
#   hdf_path       Path to the .hdf exported from Vivado (includes bitstream)
#   src_dir        Path to directory containing C source files
#   workspace_dir  Path where the SDK workspace will be created
#   tile_size      Optional TILE value for tinyllm_inference.c (default: 16)
#
# Output:
#   <workspace_dir>/tinyllm_app/Debug/tinyllm_app.elf
###############################################################################

if {[llength $argv] < 3} {
    puts "ERROR: Usage: xsct build_app.tcl <hdf_path> <src_dir> <workspace_dir> [tile_size]"
    exit 1
}

set HDF_PATH  [file normalize [lindex $argv 0]]
set SRC_DIR   [file normalize [lindex $argv 1]]
set WS_DIR    [file normalize [lindex $argv 2]]
set TILE_SIZE [expr {[llength $argv] > 3 ? [lindex $argv 3] : "16"}]

if {![regexp {^[0-9]+$} $TILE_SIZE] || $TILE_SIZE < 1} {
    puts "ERROR: invalid tile_size '$TILE_SIZE' (must be positive integer)"
    exit 1
}

puts "============================================================"
puts "  SDK Build — TinyLLM Inference App"
puts "  HDF:       $HDF_PATH"
puts "  Sources:   $SRC_DIR"
puts "  Workspace: $WS_DIR"
puts "  TILE:      $TILE_SIZE"
puts "============================================================"

# Validate inputs
if {![file exists $HDF_PATH]} {
    puts "ERROR: HDF file not found: $HDF_PATH"
    exit 1
}
if {![file isdir $SRC_DIR]} {
    puts "ERROR: Source directory not found: $SRC_DIR"
    exit 1
}

# Clean workspace if it already exists
if {[file isdir $WS_DIR]} {
    puts "  Cleaning existing workspace..."
    file delete -force $WS_DIR
}
file mkdir $WS_DIR

# Set workspace
setws $WS_DIR

# 1. Create hardware platform from HDF
puts "  Creating hardware platform..."
createhw -name hw_platform -hwspec $HDF_PATH

# 2. Create standalone BSP for ARM Cortex-A9 #0
puts "  Creating BSP..."
createbsp -name standalone_bsp \
    -hwproject hw_platform \
    -proc ps7_cortexa9_0 \
    -os standalone

# 3. Create empty application project
puts "  Creating application project..."
createapp -name tinyllm_app \
    -hwproject hw_platform \
    -bsp standalone_bsp \
    -proc ps7_cortexa9_0 \
    -os standalone \
    -lang C \
    -app {Empty Application}

# 4. Import source files
puts "  Importing sources from $SRC_DIR..."
importsources -name tinyllm_app -path $SRC_DIR

set APP_DIR "${WS_DIR}/tinyllm_app"
set APP_SRC "${APP_DIR}/src/tinyllm_inference.c"

# 4a. Force app TILE to match HLS tile_size for this design point.
if {[file exists $APP_SRC]} {
    set fh [open $APP_SRC r]
    set src [read $fh]
    close $fh

    set src_orig $src
    regsub -all {#define[ \t]+TILE[ \t]+[0-9]+} $src "#define TILE       $TILE_SIZE" src
    if {$src ne $src_orig} {
        set fh [open $APP_SRC w]
        puts -nonewline $fh $src
        close $fh
        puts "  Patched tinyllm_inference.c TILE=$TILE_SIZE."
    } else {
        puts "  WARNING: TILE define not found in tinyllm_inference.c (left unchanged)."
    }
} else {
    puts "  WARNING: tinyllm_inference.c not found in workspace (tile patch skipped)."
}

# 4b. Increase heap/stack in linker script for model/tokenizer allocations.
set LSCRIPT "${APP_DIR}/src/lscript.ld"
set CPROJ "${APP_DIR}/.cproject"
if {[file exists $LSCRIPT]} {
    set fh [open $LSCRIPT r]
    set ls [read $fh]
    close $fh

    # Keep stack modest, but give enough heap for runtime allocations.
    regsub -all {_STACK_SIZE = DEFINED\(_STACK_SIZE\) \? _STACK_SIZE : 0x[0-9A-Fa-f]+;} $ls {_STACK_SIZE = DEFINED(_STACK_SIZE) ? _STACK_SIZE : 0x20000;} ls
    regsub -all {_HEAP_SIZE = DEFINED\(_HEAP_SIZE\) \? _HEAP_SIZE : 0x[0-9A-Fa-f]+;}  $ls {_HEAP_SIZE = DEFINED(_HEAP_SIZE) ? _HEAP_SIZE : 0x08000000;} ls

    set fh [open $LSCRIPT w]
    puts -nonewline $fh $ls
    close $fh
    puts "  Patched lscript.ld (_HEAP_SIZE=128MB, _STACK_SIZE=128KB)."
} else {
    puts "  WARNING: lscript.ld not found, heap/stack patch skipped."
}

# 4c. Optionally add prebuilt model/tokenizer objects and libm
set MODEL_OBJ_SRC "${SRC_DIR}/model_ref.o"
set TOKENIZER_OBJ_SRC "${SRC_DIR}/tokenizer_ref.o"
if {[file exists $MODEL_OBJ_SRC] && [file exists $TOKENIZER_OBJ_SRC]} {
    puts "  Adding prebuilt model/tokenizer objects..."
    file copy -force $MODEL_OBJ_SRC "${APP_DIR}/src/model_ref.o"
    file copy -force $TOKENIZER_OBJ_SRC "${APP_DIR}/src/tokenizer_ref.o"

    # Patch .cproject so generated makefiles include USER_OBJS and -lm.
    if {[file exists $CPROJ]} {
        set fh [open $CPROJ r]
        set cp [read $fh]
        close $fh

        if {[string first "model_ref.o" $cp] < 0} {
            regsub -all {paths="\$\(USER_OBJS\)"} $cp {paths="../src/model_ref.o;../src/tokenizer_ref.o;$(USER_OBJS)"} cp
        }
        regsub -all -- {-Wl,--start-group,-lxil,-lgcc,-lc,--end-group} $cp {-Wl,--start-group,-lxil,-lgcc,-lc,-lm,--end-group} cp

        set fh [open $CPROJ w]
        puts -nonewline $fh $cp
        close $fh
        puts "  Patched .cproject with USER_OBJS and -lm."
    } else {
        puts "  WARNING: .cproject not found, skipping linker patch."
    }

    # Best effort patch if objects.mk already exists.
    set OBJ_MK "${APP_DIR}/Debug/objects.mk"
    if {[file exists $OBJ_MK]} {
        set fh [open $OBJ_MK r]
        set mk [read $fh]
        close $fh

        regsub {USER_OBJS :=.*} $mk "USER_OBJS := ./src/model_ref.o ./src/tokenizer_ref.o" mk
        if {[string first "-lm" $mk] < 0} {
            regsub {LIBS := (.*)} $mk {LIBS := \1 -lm} mk
        }

        set fh [open $OBJ_MK w]
        puts -nonewline $fh $mk
        close $fh
        puts "  Patched objects.mk with USER_OBJS (+-lm)."
    } else {
        puts "  WARNING: objects.mk not found, skipping USER_OBJS patch."
    }
} else {
    puts "  model_ref.o/tokenizer_ref.o not found in src; building without external model objects."
}

# 4d. Force optimized app build flags (Debug config is used by default in batch).
if {[file exists $CPROJ]} {
    set fh [open $CPROJ r]
    set cp [read $fh]
    close $fh

    set cp_orig $cp
    regsub -all -- {-O0} $cp {-O2} cp
    regsub -all -- {-g3} $cp {-g0} cp

    if {$cp ne $cp_orig} {
        set fh [open $CPROJ w]
        puts -nonewline $fh $cp
        close $fh
        puts "  Patched .cproject optimization flags (-O2 -g0)."
    } else {
        puts "  .cproject optimization flags already set."
    }
} else {
    puts "  WARNING: .cproject not found, optimization patch skipped."
}

# 5. Use Release configuration for app (keeps BSP in standard mode).
if {[catch {configapp -app tinyllm_app build-config release} cfg_err]} {
    puts "  WARNING: failed to set release build-config ($cfg_err)."
    puts "  Continuing with default build configuration."
} else {
    puts "  tinyllm_app build-config set to release."
}

# 6. Build everything
puts "  Building..."
projects -build

# 7. Verify ELF was generated
set elf_path "${WS_DIR}/tinyllm_app/Debug/tinyllm_app.elf"
if {[file exists $elf_path]} {
    puts "  SUCCESS: ELF generated at $elf_path"
    puts "  Size: [file size $elf_path] bytes"
} else {
    puts "  WARNING: ELF not found at expected path"
    puts "  Checking Release..."
    set elf_path "${WS_DIR}/tinyllm_app/Release/tinyllm_app.elf"
    if {[file exists $elf_path]} {
        puts "  SUCCESS: ELF generated at $elf_path"
    } else {
        puts "  ERROR: Build may have failed"
        exit 1
    }
}

puts "============================================================"
puts "  Build complete."
puts "============================================================"
exit 0
