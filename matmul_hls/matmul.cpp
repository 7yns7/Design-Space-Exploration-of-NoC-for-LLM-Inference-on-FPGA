/**
 * matmul.cpp — Matrix multiplication HLS kernel
 *
 * Data type : ap_fixed<16,8>  (INT8 equivalent precision)
 * Tile size : TILE_SIZE×TILE_SIZE (default 16, override via -DTILE_SIZE=N)
 * Max       : validated up to 32x32 in DSE flow
 * Interfaces: m_axi gmem0 (A), gmem1 (B), gmem2 (C)
 *             s_axilite control (A, B, C, n_size, return)
 *
 * Used as tiled GEMM building block:
 *   Full matrix C[M×N] += A[M×K] * B[K×N]  is computed by the ARM PS
 *   calling this kernel repeatedly on TILE_SIZE×TILE_SIZE tiles staged
 *   through BRAMs.
 */
#include "matmul.h"
#include <string.h>

#ifndef PARTITION_FACTOR
#define PARTITION_FACTOR TILE_SIZE
#endif

#ifndef PIPELINE_II
#define PIPELINE_II 1
#endif

#ifndef UNROLL_FACTOR
#define UNROLL_FACTOR TILE_SIZE
#endif

void matmul(
    data_t *A,
    data_t *B,
    data_t *C,
    ap_uint<16> n_size
) {
// ---- Interfaces ----
#pragma HLS INTERFACE m_axi port=A offset=slave bundle=gmem0 depth=1024 \
    max_read_burst_length=32 max_write_burst_length=32
#pragma HLS INTERFACE m_axi port=B offset=slave bundle=gmem1 depth=1024 \
    max_read_burst_length=32 max_write_burst_length=32
#pragma HLS INTERFACE m_axi port=C offset=slave bundle=gmem2 depth=1024 \
    max_read_burst_length=32 max_write_burst_length=32

#pragma HLS INTERFACE s_axilite port=A     bundle=control
#pragma HLS INTERFACE s_axilite port=B     bundle=control
#pragma HLS INTERFACE s_axilite port=C     bundle=control
#pragma HLS INTERFACE s_axilite port=n_size bundle=control
#pragma HLS INTERFACE s_axilite port=return bundle=control

// ---- Local arrays ----
    data_t A_local[TILE_SIZE][TILE_SIZE];
    data_t B_local[TILE_SIZE][TILE_SIZE];
    data_t C_local[TILE_SIZE][TILE_SIZE];

    // Partition/pipeline/unroll are configured by run_hls.tcl directives.
    // Keep source pragmas static to avoid toolchain issues with macro factors.

// ---- Clamp size ----
    ap_uint<16> size = (n_size > TILE_SIZE) ? (ap_uint<16>)TILE_SIZE : n_size;

// ---- Load A ----
    LOAD_A_ROW:
    for (int i = 0; i < size; i++) {
        LOAD_A_COL:
        for (int j = 0; j < size; j++) {
            A_local[i][j] = A[i * TILE_SIZE + j];
        }
    }

// ---- Load B ----
    LOAD_B_ROW:
    for (int i = 0; i < size; i++) {
        LOAD_B_COL:
        for (int j = 0; j < size; j++) {
            B_local[i][j] = B[i * TILE_SIZE + j];
        }
    }

// ---- Compute C = A × B ----
    COMPUTE_I:
    for (int i = 0; i < size; i++) {
        COMPUTE_J:
        for (int j = 0; j < size; j++) {
            data_t sum = 0;

            COMPUTE_K:
            for (int k = 0; k < TILE_SIZE; k++) {
                if (k < size) {
                    sum += A_local[i][k] * B_local[k][j];
                }
            }
            C_local[i][j] = (data_t)sum;
        }
    }

// ---- Store C ----
    STORE_C_ROW:
    for (int i = 0; i < size; i++) {
        STORE_C_COL:
        for (int j = 0; j < size; j++) {
            C[i * TILE_SIZE + j] = C_local[i][j];
        }
    }
}

