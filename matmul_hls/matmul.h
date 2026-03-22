#ifndef MATMUL_H
#define MATMUL_H

#include <ap_fixed.h>
#include <ap_int.h>

/* Saturating 16-bit fixed point for tile IO values */
typedef ap_fixed<16, 8, AP_RND, AP_SAT> data_t;
/* Wider accumulator to avoid overflow on dot-products */
typedef ap_fixed<32, 16, AP_RND, AP_SAT> acc_t;

/* Tile size: default 16, overridable via -DTILE_SIZE=N */
#ifndef TILE_SIZE
#define TILE_SIZE 16
#endif

void matmul(
    data_t *A,
    data_t *B,
    data_t *C,
    ap_uint<16> n_size
);

#endif // MATMUL_H
