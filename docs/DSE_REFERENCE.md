# DSE Reference

This document is the source of truth for what `dse/dse_noc.py` explores and how it evaluates each point.

## 1) DSE Entrypoint

Script:
- `dse/dse_noc.py`

Main CLI options:
- `--mode {hls-only,noc-only,synth,full,board}`
- `--search {grid,nsga2}`
- `--max <N>`
- `--population <N>`
- `--mutation-rate <float>`
- `--crossover-rate <float>`
- `--seed <int>`
- `--com-port <COMx>` (board mode)
- `--xsdk <path to xsdk.bat>`
- `--dry-run`

## 2) What The DSE Explores

## 2.1 NoC design space (`NOC_DESIGN_SPACE`)

Current values in code:

- `topology`: `['flat']`
- `num_microblaze`: `[0, 1]`
- `mb_icache_kb`: `[0, 16]`
- `mb_dcache_kb`: `[0, 16]`
- `mb_fpu`: `[0, 1]`
- `mb_barrel`: `[0, 1]`
- `strategy`: `[0, 1, 2]`
- `r_register`: `[1, 8]`
- `w_register`: `[1, 8]`
- `write_acceptance`: `[2, 8]`
- `read_acceptance`: `[2, 8]`
- `write_issuing`: `[2, 8]`
- `read_issuing`: `[2, 8]`
- `data_width`: `[32]`
- `bram_kb`: `[8, 16, 32]`
- `clock_period`: `[7.0, 10.0]`

Derived rule:
- `num_matmul = 7 - num_microblaze`

Additional filters prune invalid/irrelevant combinations.
Search-efficiency filter also applied in full/synth/board merge:
- `tile_size=32` is pruned when `bram_kb < 16`.

## 2.2 HLS design space (`HLS_DESIGN_SPACE`)

Current values in code:

- `pipeline_ii`: `[1, 2]`
- `unroll_factor`: `[4, 8]`
- `partition_factor`: `[4, 8]`
- `hls_clock_period`: `[8.0]`
- `tile_size`: `[8, 16, 32]`

Filter:
- `unroll_factor <= partition_factor`

## 2.3 Current candidate counts (with current code)

Computed from repository defaults:
- NoC points: `11232`
- HLS points: `18`
- Full Cartesian points: `179712`

This is why `--max` is important in board mode.

## 3) Modes And Their Pipeline

## 3.1 `hls-only`

Runs:
- `run_hls.tcl`

Collects:
- HLS latency/resource/clock estimates (`hls_metrics.csv`)

## 3.2 `noc-only`

Runs:
- `create_design.tcl`
- `configure_crossbar.tcl`
- `run_synth.tcl`

Collects:
- Vivado timing/resource/power metrics

## 3.3 `synth`

Runs:
- HLS + NoC + synth/impl
- no board programming

## 3.4 `full`

Runs:
- same as synth
- plus simulation step (`run_sim.tcl`)

## 3.5 `board`

Runs:
- HLS + NoC + synth/impl + bitstream/HDF export
- SDK build (`build_app.tcl`)
- board programming and execution (`program_and_run.tcl`)
- UART capture and CSV parsing

## 4) Search Strategy

## 4.1 Grid

- deterministic walk over candidate list
- useful for exhaustive small spaces

## 4.2 NSGA II (`--search nsga2`)

Implemented in `dse_noc.py` with:
- random initialization of population
- tournament selection by Pareto rank + crowding distance
- crossover + mutation on design genes
- survivor selection by non dominated sorting + crowding

Controls:
- `--population`
- `--mutation-rate`
- `--crossover-rate`
- `--seed`

## 5) Scoring Model

For each valid point (`status=OK`):

- `perf_score`: combines HLS latency, timing penalties, Fmax normalization, and board inference time when available
- `area_score`: weighted LUT/FF/BRAM/DSP utilization
- `power_score`: total power if available, else dynamic power
- `pareto_score`: weighted sum used for quick ranking in reports

Pareto front itself is computed as non dominated points over:
- perf_score
- area_score
- power_score

## 6) Per Point Output Structure

`dse/results/<config_id>/`

Typical subfolders:
- `hls/`
  - `hls_metrics.csv`
  - HLS reports
  - packaged IP (`matmul_prj/solution1/impl/ip/...`)
- `vivado/`
  - `synth_metrics.csv`
  - utilization/timing/power reports
  - `design.bit`, `design.hdf` (board mode)
  - `uart_output.txt` (board mode)
  - `*_error.log` files if failures
- `sdk_ws/` (board mode)
  - generated XSCT workspace, BSP, app, ELF

Global outputs:
- `dse/results/dse_<timestamp>.json`
- `dse/results/dse_<timestamp>.csv`

## 7) Board CSV Parsing Contract

`run_on_board()` expects UART text delimited by:
- `DSE_CSV_BEGIN`
- `DSE_CSV_END`

It parses header + rows and extracts:
- `inference_cycles`
- `inference_us`
- `matmul_calls`
- `mtokens_per_sec` (converted to `tokens_per_sec` by dividing by 1000)

If these markers are missing, point status will be failure class (`BOARD_FAIL`, `UART_ERROR`, etc.).

## 8) Important Implementation Details

- `build_app.tcl` receives `tile_size` from DSE point and patches `#define TILE ...` in workspace copy of `tinyllm_inference.c`.
- `run_on_board()` retries SDK build once if ELF is missing.
- `run_on_board()` keeps only the latest benchmark section in UART to avoid stale lines from previous runs.
- Board mode timeout for UART capture is long (`20 min`) to tolerate heavy runs.

## 9) Minimal Useful Command Patterns

One board point:

```powershell
python dse/dse_noc.py --mode board --search nsga2 --max 1 --population 10 --seed 42 --com-port COM7
```

Short HLS scan:

```powershell
python dse/dse_noc.py --mode hls-only --max 12 --search grid
```

NoC scan without board programming:

```powershell
python dse/dse_noc.py --mode noc-only --max 50 --search nsga2
```

## 10) Extending The Search Space Safely

When adding new tunables:

1. Add value list in design space dict.
2. Add filters for illegal combinations.
3. Ensure TCL scripts actually consume the parameter.
4. Ensure app/runtime also consumes it if software dependent.
5. Run small `--max` smoke tests first in `synth` mode.
6. Only then run `board` mode.

This avoids burning time on points that are syntactically valid but functionally disconnected from the flow.
