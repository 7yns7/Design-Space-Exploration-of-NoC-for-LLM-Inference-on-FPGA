# NoC8x8 TinyStories Accelerator (ZedBoard)

This repository contains a full hardware software exploration flow for running a TinyStories 15M int8 model on ZedBoard (Zynq 7020), with an AXI NoC and multiple HLS `matmul` accelerators.

The project is not just one Vivado design. It is a complete pipeline:
- HLS kernel synthesis and IP packaging (`matmul_hls`)
- Dynamic block design generation and NoC configuration (`dse/tcl`)
- Vivado synthesis implementation bitstream export
- SDK app build for PS Cortex A9
- JTAG program and UART benchmark capture
- Multi objective DSE (NSGA II or grid), plus Pareto plotting

## Documentation Index

Read these in order for an end to end understanding:

1. [Architecture](docs/ARCHITECTURE.md)
2. [Build And Run](docs/BUILD_AND_RUN.md)
3. [DSE Reference](docs/DSE_REFERENCE.md)
4. [Performance Tuning](docs/PERFORMANCE_TUNING.md)
5. [Troubleshooting](docs/TROUBLESHOOTING.md)

## What Is In This Repo

### Main folders

- `dse/`
  - `dse_noc.py`: DSE orchestrator (HLS, NoC, synth, board run)
  - `plot_results.py`: plots and text report from DSE JSON
  - `tcl/`: Vivado XSCT XSDB scripts
  - `sw/tinyllm_app/src/`: TinyStories inference app (CPU + HW matmul paths)
  - `results/`: generated design points, logs, UART outputs, metrics
- `matmul_hls/`
  - HLS kernel source (`matmul.cpp`, `matmul.h`)
  - baseline HLS solution artifacts
- `ip_repo/`
  - custom IP repository used by block design integration
- `tools/`
  - model and tokenizer conversion utilities
- `project_1/`
  - legacy/generated Vivado project artifacts (not the DSE driver)

### Key root files

- `runarm9.c`, `helloworld (1).c`, `model (1).o`, `tokenizer.o`
  - legacy/reference files from earlier standalone flows
- `stories15M.pt`, `tokenizer.bin`
  - source assets used to build model/tokenizer artifacts

## End To End Pipeline

High level flow executed by `dse/dse_noc.py` in `--mode board`:

1. Build candidate design points from NoC and HLS spaces.
2. Run HLS (`run_hls.tcl`) to synthesize `matmul` with selected directives.
3. Re integrate block design (`create_design.tcl`) with selected topology and number of accelerators.
4. Configure crossbar (`configure_crossbar.tcl`) with strategy/register/acceptance/issuing/clock.
5. Run synthesis and implementation (`run_synth.tcl`) and export `design.bit` + `design.hdf`.
6. Build SDK app (`build_app.tcl`) from `dse/sw/tinyllm_app/src`.
7. Program board and run app (`program_and_run.tcl`) via XSDB.
8. Capture UART and parse benchmark CSV between `DSE_CSV_BEGIN` and `DSE_CSV_END`.
9. Save aggregate metrics into timestamped JSON CSV under `dse/results/`.

## Quick Start

## Prerequisites

- Windows environment
- Vivado 2019.1 and SDK 2019.1
- ZedBoard connected via JTAG and UART
- Python 3.10+ recommended
- Python deps:

```powershell
pip install -r dse/requirements.txt
```

## A) Run one board point through DSE

```powershell
python dse/dse_noc.py --mode board --search nsga2 --max 1 --population 10 --seed 42 --com-port COM7
```

This runs full HLS + Vivado + SDK + board execution for one evaluated point.

## B) Rebuild SDK only for an existing bitstream/hdf (no resynth)

```powershell
& "C:\Xilinx\SDK\2019.1\bin\xsct.bat" `
  "dse/tcl/build_app.tcl" `
  "dse/results/full_3747/vivado/design.hdf" `
  "dse/sw/tinyllm_app/src" `
  "dse/results/full_3747/sdk_ws_rerun" `
  "16"
```

## C) Program and run manually (no DSE loop)

```powershell
& "C:\Xilinx\SDK\2019.1\bin\xsdb.bat" `
  "dse/tcl/program_and_run.tcl" `
  "dse/results/full_3747/vivado/design.bit" `
  "dse/results/full_3747/sdk_ws_rerun/tinyllm_app/Debug/tinyllm_app.elf" `
  "dse/results/full_3747/sdk_ws_rerun/hw_platform"
```

Then capture UART separately:

```powershell
python -m serial.tools.miniterm COM7 115200 --raw
```

## D) Plot DSE results

```powershell
python dse/plot_results.py dse/results/dse_YYYYMMDD_HHMMSS.json
```

## Where Outputs Go

For each config id (example: `full_3747`):

- `dse/results/full_3747/hls/`
  - `hls_metrics.csv`, HLS report, packaged IP
- `dse/results/full_3747/vivado/`
  - `synth_metrics.csv`, utilization/timing/power reports
  - `design.bit`, `design.hdf`, `uart_output.txt`
- `dse/results/full_3747/sdk_ws*/`
  - generated SDK workspace and `tinyllm_app.elf`

Global summary files:

- `dse/results/dse_<timestamp>.json`
- `dse/results/dse_<timestamp>.csv`

## Current Runtime Path Used By TinyLLM App

The active inference code path in `tinyllm_inference.c` reads model/tokenizer via linker symbols:
- `_binary_model_bin_start`
- `_binary_tokenizer_bin_start`

`build_app.tcl` attempts to include:
- `model_ref.o`
- `tokenizer_ref.o`

These object files are currently the main path used by board runs.

`weights_data.c` and `tokenizer_table.c` exist in the source tree but are legacy/alternative artifacts and are not the primary data path in the current reference flow.

## Notes On DSE Scope

Current DSE spaces include:
- NoC parameters (strategy/registers/acceptance/issuing/clock)
- BRAM aperture per bank (`bram_kb`)
- MicroBlaze presence and options (`num_microblaze` in `{0,1}`)
- Derived `num_matmul = 7 - num_microblaze`
- HLS parameters (`pipeline_ii`, `unroll_factor`, `partition_factor`, `tile_size`, `hls_clock_period`)

So yes, matrix tile size (`tile_size`) is currently explored (`8` and `16`) and propagated to both HLS and SDK app build.

## Recommended Reading Order

If you are onboarding now:

1. Start with [Architecture](docs/ARCHITECTURE.md)
2. Follow [Build And Run](docs/BUILD_AND_RUN.md)
3. Use [DSE Reference](docs/DSE_REFERENCE.md) for parameter level understanding
4. Use [Performance Tuning](docs/PERFORMANCE_TUNING.md) when optimizing
5. Keep [Troubleshooting](docs/TROUBLESHOOTING.md) open during experiments
