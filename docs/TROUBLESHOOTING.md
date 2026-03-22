# Troubleshooting

This guide lists the most common failures seen in this project and how to fix them quickly.

## 1) XSCT BSP creation fails with permission denied

Symptom example:
- error deleting `...standalone_v7_0...xparameters_ps.h`: permission denied
- `Failed to create BSP project standalone_bsp`

Cause:
- existing workspace files locked by another process (SDK, terminal, indexer, antivirus)

Fix:
1. close any SDK/IDE windows using that workspace
2. close any terminal inside workspace
3. rebuild into a fresh workspace path

Recommended command pattern:

```powershell
& "C:\Xilinx\SDK\2019.1\bin\xsct.bat" `
  "dse/tcl/build_app.tcl" `
  "dse/results/full_3747/vivado/design.hdf" `
  "dse/sw/tinyllm_app/src" `
  "dse/results/full_3747/sdk_ws_rerun_new"
```

## 2) ELF not found after SDK build

Symptom:
- board flow says `ELF introuvable` / `NO_ELF`

Cause:
- intermittent XSCT failure or incomplete build

What the flow already does:
- `dse_noc.py` retries SDK build once automatically

Manual checks:
- inspect `sdk_build_error.log` or `sdk_retry_error.log`
- verify either path exists:
  - `.../tinyllm_app/Debug/tinyllm_app.elf`
  - `.../tinyllm_app/Release/tinyllm_app.elf`

## 3) Program step fails (`PROGRAM_FAIL`)

Symptom:
- `program_error.log` created
- board not executing app

Checks:
1. JTAG cable connected
2. board powered
3. target visible in XSDB
4. `design.bit`, `tinyllm_app.elf`, and `hw_platform/ps7_init.tcl` exist

Manual re-run:

```powershell
& "C:\Xilinx\SDK\2019.1\bin\xsdb.bat" `
  "dse/tcl/program_and_run.tcl" `
  "<design.bit>" "<tinyllm_app.elf>" "<hw_platform_dir>"
```

## 4) UART output missing or incomplete

Symptom:
- no benchmark text
- no `DSE_CSV_END`
- DSE parser returns fail

Checks:
1. correct COM port (`--com-port`)
2. correct baud (`115200`)
3. serial port not already open by another program
4. app actually started (check JTAG/program logs)

Manual capture:

```powershell
python -m serial.tools.miniterm COM7 115200 --raw
```

## 5) Duplicate banner / stale UART lines

Symptom:
- benchmark banner appears twice or includes old run text

Cause:
- serial buffer contains old data

Flow behavior:
- board runner calls `ser.reset_input_buffer()` and keeps latest benchmark section

Manual fix:
- reconnect miniterm after program run
- power cycle board if needed

## 6) Garbled console characters

Symptom:
- strange symbols appear instead of readable punctuation/accents

Cause:
- encoding mismatch in Windows console

Impact:
- cosmetic only; metrics parsing usually unaffected

Optional fix:

```powershell
chcp 65001
```

## 7) App appears stuck after `OK: X matmul HW instances initialized`

Symptom:
- long silence before story output

Possible causes:
- heavy first time initialization/prepack
- model load overhead
- true runtime hang in HW path

Actions:
1. wait enough (first run can be long)
2. check if self test line appears
3. compare with CPU forced path (`FORCE_CPU_MATMUL=1`) for control
4. if only HW hangs, inspect matmul path and thresholds

## 8) Story output is repetitive or nonsense (`ushush...`)

Symptom:
- repeated tokens, poor coherence

Interpretation:
- likely numerical mismatch in HW path, not tokenizer issue alone

Checks:
1. run CPU only baseline
2. run HW self test
3. verify tile size consistency (HLS vs app build)
4. inspect quantization conversions and scaling constants
5. ensure prepack path is valid for tensor dimensions

## 9) HW slower than CPU only

This is common early in optimization.

Likely reason:
- offload overhead larger than compute gain for current dispatch and tile pipeline

First actions:
1. increase HW minimum GEMM threshold
2. profile copy/launch/wait overhead separately
3. verify multi instance utilization
4. only then trust DSE sweeps for closing remaining gap

See: `docs/PERFORMANCE_TUNING.md`

## 10) `Detected 0 matmul instances`

Symptom:
- app falls back to CPU only

Possible causes:
- bitstream does not match expected BD
- matmul IP not integrated in generated design
- wrong HDF/bit pair used at run time

Checks:
- ensure bit/hdf come from same config folder and run
- inspect Vivado reports for matmul instance count
- rebuild design point with board mode if uncertain

## 11) Build compiles unwanted sources or wrong model path confusion

Current source directory includes both:
- `model_ref.o` + `tokenizer_ref.o` (active path)
- `weights_data.c` + `tokenizer_table.c` (legacy/alternative)

If behavior is unexpected, confirm which symbols are referenced by `tinyllm_inference.c`:
- `_binary_model_bin_start`
- `_binary_tokenizer_bin_start`

and confirm `build_app.tcl` patched USER_OBJS correctly.

## 12) Where To Find Logs Quickly

Per design point:
- `dse/results/<config_id>/hls/hls_error.log`
- `dse/results/<config_id>/vivado/synth_error.log`
- `dse/results/<config_id>/vivado/program_error.log`
- `dse/results/<config_id>/vivado/sdk_build_error.log`
- `dse/results/<config_id>/vivado/uart_output.txt`

Global:
- `dse/results/integration_errors/`

## 13) Minimal Diagnostic Checklist Before Reporting A Bug

Always provide:
1. exact command line
2. config id
3. relevant log file paths
4. whether CPU only path works
5. whether HW self test passes
6. UART snippet containing `DSE_CSV_BEGIN/END`

This cuts debug time dramatically.
