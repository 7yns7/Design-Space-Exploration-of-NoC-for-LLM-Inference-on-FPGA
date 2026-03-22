# Build And Run

This document is the operational guide for rebuilding and rerunning the project without guessing steps.

It covers:
- Full DSE board run
- SDK only rebuild (no full synth)
- Manual bitstream + ELF run
- UART capture
- Typical rerun loops for rapid software iteration

## 1) Environment Setup

## 1.1 Required toolchain

- Vivado 2019.1
- Xilinx SDK 2019.1 (`xsct.bat`, `xsdb.bat`)
- Python 3.x
- Python package `pyserial` for UART capture in board mode

Install Python deps:

```powershell
pip install -r dse/requirements.txt
```

## 1.2 Typical absolute paths

Adjust if your install differs:

- Vivado: `C:\Xilinx\Vivado\2019.1\bin\vivado.bat`
- Vitis HLS: `C:\Xilinx\Vivado\2019.1\bin\vivado_hls.bat`
- XSCT: `C:\Xilinx\SDK\2019.1\bin\xsct.bat`
- XSDB: `C:\Xilinx\SDK\2019.1\bin\xsdb.bat`

## 1.3 Board connections

- JTAG connected and visible to XSDB
- UART connected and mapped to expected COM port (example `COM7`)

## 2) Full DSE Board Run (single point)

Use this when you want end to end evaluation of one design point.

```powershell
python dse/dse_noc.py `
  --mode board `
  --search nsga2 `
  --max 1 `
  --population 10 `
  --seed 42 `
  --com-port COM7
```

What it does:
1. HLS run
2. NoC integration/config
3. Vivado synth + bitstream + HDF
4. SDK workspace build
5. Program board
6. Capture UART and parse CSV

Main artifacts:
- `dse/results/<config_id>/vivado/design.bit`
- `dse/results/<config_id>/vivado/design.hdf`
- `dse/results/<config_id>/vivado/uart_output.txt`
- `dse/results/dse_<timestamp>.json`
- `dse/results/dse_<timestamp>.csv`

## 3) SDK Only Rebuild (No Full Synth)

Use this when you already have a `design.hdf` and only changed C code.

Command pattern:

```powershell
& "C:\Xilinx\SDK\2019.1\bin\xsct.bat" `
  "dse/tcl/build_app.tcl" `
  "dse/results/full_3747/vivado/design.hdf" `
  "dse/sw/tinyllm_app/src" `
  "dse/results/full_3747/sdk_ws_rerun" `
  "16"
```

Arguments:
1. HDF path
2. source dir (`tinyllm_app/src`)
3. output SDK workspace
4. optional tile size (patched into workspace `tinyllm_inference.c`)

Expected success signal:
- `SUCCESS: ELF generated at .../tinyllm_app.elf`

## 3.1 If workspace delete fails (permission denied)

Common on Windows if files are still locked.

Fix options:
- Close SDK/IDE processes
- Close terminal/miniterm still using workspace files
- Use a new workspace path each run (recommended)

Example:

```powershell
& "C:\Xilinx\SDK\2019.1\bin\xsct.bat" `
  "dse/tcl/build_app.tcl" `
  "dse/results/full_3747/vivado/design.hdf" `
  "dse/sw/tinyllm_app/src" `
  "dse/results/full_3747/sdk_ws_rerun_2" `
  "16"
```

## 4) Manual Program + Run (from existing bit/hdf + elf)

If synth is already done, do not rerun DSE just to execute software.

```powershell
& "C:\Xilinx\SDK\2019.1\bin\xsdb.bat" `
  "dse/tcl/program_and_run.tcl" `
  "dse/results/full_3747/vivado/design.bit" `
  "dse/results/full_3747/sdk_ws_rerun/tinyllm_app/Debug/tinyllm_app.elf" `
  "dse/results/full_3747/sdk_ws_rerun/hw_platform"
```

This script:
- connects JTAG
- resets system
- programs FPGA
- runs `ps7_init`
- downloads ELF
- starts execution (`con`)

UART capture is separate.

## 5) UART Capture

## 5.1 Live terminal

```powershell
python -m serial.tools.miniterm COM7 115200 --raw
```

Look for:
- benchmark banner
- `DSE_CSV_BEGIN`
- CSV row
- `DSE_CSV_END`

## 5.2 File output in board mode

When run through `dse_noc.py --mode board`, UART is automatically saved to:

- `dse/results/<config_id>/vivado/uart_output.txt`

## 6) Fast Iteration Loop (Recommended)

Use this loop when tuning software runtime:

1. Edit `dse/sw/tinyllm_app/src/tinyllm_inference.c`
2. SDK only rebuild (`build_app.tcl`)
3. Program with existing bitstream (`program_and_run.tcl`)
4. Capture UART
5. Repeat

No Vivado synthesis in this loop.

## 7) Useful Validation Checklist

Before blaming performance/results, verify:

- Banner appears once and run reaches CSV end marker
- `Detected X matmul instances` matches expected hardware
- `HW matmul self-test passed` when HW path is enabled
- `FORCE_CPU_MATMUL=1` is not accidentally active
- Tile size in build command matches intended test
- Prompt and generation settings are consistent between runs

## 8) Common Command Recipes

## 8.1 Run only HLS exploration

```powershell
python dse/dse_noc.py --mode hls-only --vitis-hls "C:/Xilinx/Vivado/2019.1/bin/vivado_hls.bat" --max 10
```

## 8.2 Run only NoC synth exploration

```powershell
python dse/dse_noc.py --mode noc-only --vivado "C:/Xilinx/Vivado/2019.1/bin/vivado.bat" --max 10
```

## 8.3 Run synth mode (no board programming)

```powershell
python dse/dse_noc.py --mode synth --max 5
```

## 9) Where To Look When Something Fails

Per point folder:
- HLS failure: `.../hls/hls_error.log`
- Synth failure: `.../vivado/synth_error.log`
- SDK build failure: `.../vivado/sdk_build_error.log` or `sdk_retry_error.log`
- Program failure: `.../vivado/program_error.log`
- UART raw output: `.../vivado/uart_output.txt`

Global integration logs:
- `dse/results/integration_errors/`

## 10) Reproducibility Tips

- Always record:
  - git commit hash
  - command line
  - COM port
  - config id
- keep one workspace per run to avoid file lock side effects
- keep prompt and generation token count fixed when comparing perf
- compare CPU vs HW with same build except the intended switch
