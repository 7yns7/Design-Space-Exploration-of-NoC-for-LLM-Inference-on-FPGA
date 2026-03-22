# Performance Tuning

This document focuses on one question:

How to make NoC + HW matmul faster than CPU only for TinyStories inference.

## 1) First Principles

You are comparing two full pipelines, not just one kernel:

- CPU only path:
  - no launch overhead
  - no tile staging to BRAM
  - no HW polling
- HW offload path:
  - quant/dequant work
  - tile pack/unpack and copies
  - AXI transfers and NoC contention
  - accelerator start/wait overhead

So a faster kernel can still produce slower end to end latency if orchestration overhead dominates.

## 2) Why HW Can Be Slower (Even When Self Test Passes)

Common causes in this codebase:

1. Too many small GEMMs being offloaded.
2. Per tile data movement overhead larger than compute saved.
3. Polling and control traffic overhead to AXI Lite registers.
4. Mismatch between software tile loops and HLS tile assumptions.
5. Quantization conversion overhead around HW call path.
6. NoC/crossbar settings that favor timing closure but hurt runtime throughput.
7. Underutilization of multiple matmul instances (not enough effective parallel work).

## 3) Existing Controls Already In Code

In `tinyllm_inference.c`:

- `HW_CPU_FALLBACK_D_THRESHOLD`
- `HW_MIN_GEMM_OPS`
- `HW_DONE_POLL_BACKOFF`
- `HW_BRAM_CACHE_MAINT`
- `FORCE_CPU_MATMUL`
- `HW_SELFTEST_ENABLE`

These are the first knobs to tune before touching DSE ranges.

## 4) DSE Role vs Software Role

## 4.1 What DSE can improve

- NoC timing/resource tradeoffs
- crossbar arbitration and outstanding depth behavior
- HLS II/unroll/partition/tile combinations
- achievable Fmax and power/area points

## 4.2 What DSE cannot fix by itself

- bad runtime dispatch policy
- excessive software packing/copy overhead
- inefficient polling/launch logic
- model level token generation behavior

If software overhead dominates, DSE will only move results slightly.

## 5) Recommended Optimization Order

Use this order to close the gap quickly.

## Step 1: Instrument split timing

Measure separately:
- total inference time
- matmul hw launch/wait time
- data pack/copy time
- non matmul transformer time

Do not tune blindly on final token/s only.

## Step 2: Enforce selective offload

Increase minimum HW size threshold so only heavy GEMMs go to HW.

Target outcome:
- CPU keeps tiny GEMMs
- HW gets large GEMMs where arithmetic intensity amortizes overhead

## Step 3: Validate prepack effectiveness

Ensure prepack actually reduces runtime conversion work:
- check prepack summary print
- verify most hot tensors are prepacked
- avoid repacking per token

## Step 4: Improve multi instance scheduling

If `n_hw > 1`, ensure lanes are fed efficiently and not serialized by software loops.

## Step 5: Only then run DSE sweeps

Run board mode with limited budget on meaningful ranges:
- tile size
- II/unroll/partition
- crossbar strategy/registers/acceptance/issuing

## 6) Practical Experiments (High Value)

## Experiment A: CPU baseline lock

- Build with `FORCE_CPU_MATMUL=1`
- Record prompt/gen token fixed benchmark
- Keep as reference

## Experiment B: HW with strict threshold

- HW on
- increase `HW_MIN_GEMM_OPS`
- compare total latency and `matmul_calls`

If latency drops while calls drop, you were offloading too much small work.

## Experiment C: Tile size A/B

- compare tile 8 vs 16 with same software and NoC settings
- rebuild SDK with matching tile arg
- compare both speed and output quality

## Experiment D: Polling backoff

- tune `HW_DONE_POLL_BACKOFF`
- watch whether throughput improves without correctness regressions

## 7) MicroBlaze And Performance

Short answer for current inference path:
- MicroBlaze is usually not the first lever for speedup.

Why:
- Core transformer control is on PS
- Additional MB can reduce available matmul slots (`num_matmul = 7 - num_microblaze`)
- Coordination overhead may offset gains unless workload is explicitly partitioned

When MB can help:
- dedicated data preparation or DMA style staging tasks
- truly parallel producer consumer architecture
- carefully designed shared memory protocol

For now, prioritize PS + HW matmul path efficiency first.

## 8) Correctness Before Speed

Always validate text quality and determinism while tuning:

- If output collapses to repetitive junk (`ushush...`), treat as correctness bug first.
- Passing self test only proves small matmul sanity, not full transformer numerical fidelity.

Recommended checks:
- compare first token logits CPU vs HW on same input
- track max abs error across representative layers
- keep greedy decoding (`temperature=0`) during debug

## 9) Suggested DSE Sweep After Software Stabilization

Once software path is healthy, run targeted board sweeps:

- `tile_size`: `[8,16]`
- `pipeline_ii`: `[1,2]`
- `unroll_factor`: `[4,8]`
- `partition_factor`: `[4,8]`
- `strategy`: `[0,1,2]`
- acceptance/issuing: `[2,8]`
- `clock_period`: `[7.0,10.0]`

Use small budget first (`--max 10` to `--max 30`) then expand.

## 10) Interpreting Results Correctly

Do not compare only Fmax.

You need board side metrics:
- `inference_us`
- `matmul_calls`
- tokens/s (`mtokens_per_sec`)

A design with lower Fmax can still be faster end to end if software overhead is reduced or concurrency improves.

## 11) Stop Conditions For Each Iteration

After each optimization, answer:

1. Is output still coherent?
2. Is HW still selected on intended GEMMs?
3. Is total latency lower than previous best?
4. Is improvement statistically stable across reruns?

If no to any question, rollback that change and try next lever.

## 12) Summary

- Your reasoning is correct: a large negative gap means DSE alone is not enough yet.
- First fix software offload economics and scheduling.
- Then DSE can help close remaining gap and find better hardware operating points.
- Treat CPU only baseline as a control, not as the final architecture.
