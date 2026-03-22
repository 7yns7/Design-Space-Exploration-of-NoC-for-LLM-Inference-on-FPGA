/* Inference for Llama-2 Transformer model in pure C, int8 quantized forward pass. */

#include "xil_printf.h"
#include "xtime_l.h"
#include "xparameters.h"
#include "xmatmul.h"
#include "xil_cache.h"
#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>
#include <stdint.h>
#include <math.h>
#include <string.h>

#define NUM_RUNS   1
#define NUM_TOKENS 20
#define TILE       16
#define MAX_MM     7
#define D_WIDTH    2
#define TILE_ELEMS (TILE * TILE)
#define TILE_BYTES (TILE_ELEMS * D_WIDTH)
#define HW_CPU_FALLBACK_D_THRESHOLD 4096
/* Below this GEMM size, SW overhead tends to dominate HW launch/copy costs. */
#define HW_MIN_GEMM_OPS 131072
/* BRAM is MMIO in this design; cache maintenance here adds large overhead. */
#define HW_BRAM_CACHE_MAINT 0
/* Reduce excessive AP_CTRL polling traffic while waiting for tile completion. */
#define HW_DONE_POLL_BACKOFF 32
/* Fixed pre-scale for int8->fix16 path: S=64, so inputs are multiplied by 4. */
#define HW_Q_SCALE_INPUT_MUL 4
#define HW_QDOT_OUTPUT_MUL   16.0f

/* Debug/quality controls */
#define FORCE_CPU_MATMUL     0      /* 1 = disable HW matmul path */
#define DECODING_TEMPERATURE 0.0f   /* 0.0 = greedy (most stable output) */
#define DECODING_TOPP        1.0f
#define HW_SELFTEST_ENABLE   1
#define HW_SELFTEST_MAX_ERR  0.75f

// ----------------------------------------------------------------------------
// Globals
int GS = 0; // group size global for quantization of the weights
static XMatmul mm_hw[MAX_MM];
static int n_hw = 0;
static int mm_call_count = 0;
static u8 mm_lane_cfg_ready[MAX_MM];

#ifdef XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
  #define BRAM0 XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
#else
  #define BRAM0 0x40000000
#endif
#ifdef XPAR_AXI_BRAM_CTRL_0_S_AXI_HIGHADDR
  #define BRAM0_HIGH XPAR_AXI_BRAM_CTRL_0_S_AXI_HIGHADDR
#else
  #define BRAM0_HIGH (BRAM0 + 0x1FFFU)
#endif
#ifdef XPAR_AXI_BRAM_CTRL_1_S_AXI_BASEADDR
  #define BRAM1 XPAR_AXI_BRAM_CTRL_1_S_AXI_BASEADDR
#else
  #define BRAM1 0x40008000
#endif
#ifdef XPAR_AXI_BRAM_CTRL_1_S_AXI_HIGHADDR
  #define BRAM1_HIGH XPAR_AXI_BRAM_CTRL_1_S_AXI_HIGHADDR
#else
  #define BRAM1_HIGH (BRAM1 + 0x1FFFU)
#endif
#ifdef XPAR_AXI_BRAM_CTRL_2_S_AXI_BASEADDR
  #define BRAM2 XPAR_AXI_BRAM_CTRL_2_S_AXI_BASEADDR
#else
  #define BRAM2 0x40010000
#endif
#ifdef XPAR_AXI_BRAM_CTRL_2_S_AXI_HIGHADDR
  #define BRAM2_HIGH XPAR_AXI_BRAM_CTRL_2_S_AXI_HIGHADDR
#else
  #define BRAM2_HIGH (BRAM2 + 0x1FFFU)
#endif

#define BRAM0_SLOT_BYTES ((u32)(BRAM0_HIGH - BRAM0 + 1U))
#define BRAM1_SLOT_BYTES ((u32)(BRAM1_HIGH - BRAM1 + 1U))
#define BRAM2_SLOT_BYTES ((u32)(BRAM2_HIGH - BRAM2 + 1U))

static u32 bram_base[3] = { BRAM0, BRAM1, BRAM2 };

typedef s16 fix16_t;
#define FIX_SCALE 256.0f

static fix16_t tile_A_bank[MAX_MM][TILE_ELEMS];
static fix16_t tile_B_bank[MAX_MM][TILE_ELEMS];
static fix16_t tile_C_bank[MAX_MM][TILE_ELEMS];

static inline fix16_t to_fix(float f) {
    float v = f * FIX_SCALE;
    if (v > 32767.0f) return 32767;
    if (v < -32768.0f) return -32768;
    return (fix16_t)v;
}

static inline float to_flt(fix16_t v) {
    return (float)v / FIX_SCALE;
}

static void bram_write(int idx, u32 off, const fix16_t *m, int n) {
    volatile u16 *dst = (volatile u16 *)(bram_base[idx] + off);
    memcpy((void *)dst, m, n * D_WIDTH);
#if HW_BRAM_CACHE_MAINT
    Xil_DCacheFlushRange(bram_base[idx] + off, n * D_WIDTH);
#endif
}

static void bram_read(int idx, u32 off, fix16_t *m, int n) {
#if HW_BRAM_CACHE_MAINT
    Xil_DCacheInvalidateRange(bram_base[idx] + off, n * D_WIDTH);
#endif
    volatile u16 *src = (volatile u16 *)(bram_base[idx] + off);
    memcpy(m, (const void *)src, n * D_WIDTH);
}

static int hls_tile_mm_start(int hw) {
    if (n_hw <= 0) return 0;
    if (hw < 0 || hw >= n_hw) hw = 0;
    XMatmul *inst = &mm_hw[hw];
    XMatmul_Start(inst);
    return 1;
}

static int hls_tile_mm_done(int hw) {
    if (n_hw <= 0) return 1;
    if (hw < 0 || hw >= n_hw) hw = 0;
    return XMatmul_IsDone(&mm_hw[hw]);
}

static int init_mm_hw(int count) {
    n_hw = (count > MAX_MM) ? MAX_MM : count;
    for (int i = 0; i < n_hw; i++) {
        int st = XMatmul_Initialize(&mm_hw[i], (u16)i);
        if (st != XST_SUCCESS) {
            xil_printf("WARNING: matmul_%d init failed (%d), fallback CPU\r\n", i, st);
            n_hw = 0;
            return -1;
        }
        mm_lane_cfg_ready[i] = 0;
    }
    return 0;
}

// ----------------------------------------------------------------------------
// ELF sections

extern const unsigned char _binary_model_bin_start[] __attribute__((aligned(4)));
extern const unsigned char _binary_model_bin_end[] __attribute__((aligned(4)));
extern const unsigned int  _binary_model_bin_size __attribute__((aligned(4)));

extern unsigned char _binary_tokenizer_bin_start[] __attribute__((aligned(4)));
extern unsigned char _binary_tokenizer_bin_end[] __attribute__((aligned(4)));
extern unsigned char _binary_tokenizer_bin_size[] __attribute__((aligned(4)));

// ----------------------------------------------------------------------------
// Transformer model

typedef struct {
    int dim; // transformer dimension
    int hidden_dim; // for ffn layers
    int n_layers; // number of layers
    int n_heads; // number of query heads
    int n_kv_heads; // number of key/value heads (can be < query heads because of multiquery)
    int vocab_size; // vocabulary size, usually 256 (byte-level)
    int seq_len; // max sequence length
} Config;

typedef struct {
    int8_t* q;    // quantized values
    float* s; // scaling factors
    /* Optional HW-prepacked tiles (tk-major inside each tj tile, TILE x TILE). */
    fix16_t *hw_tiles;
    int hw_n;
    int hw_d;
    int hw_tk_tiles;
    int hw_tj_tiles;
} QuantizedTensor;

typedef struct {
    // token embedding table
    QuantizedTensor *q_tokens; // (vocab_size, dim)
    float* token_embedding_table; // same, but dequantized

    // weights for rmsnorms
    float* rms_att_weight; // (layer, dim) rmsnorm weights
    float* rms_ffn_weight; // (layer, dim)
    // weights for matmuls. note dim == n_heads * head_size
    QuantizedTensor *wq; // (layer, dim, n_heads * head_size)
    QuantizedTensor *wk; // (layer, dim, n_kv_heads * head_size)
    QuantizedTensor *wv; // (layer, dim, n_kv_heads * head_size)
    QuantizedTensor *wo; // (layer, n_heads * head_size, dim)
    // weights for ffn
    QuantizedTensor *w1; // (layer, hidden_dim, dim)
    QuantizedTensor *w2; // (layer, dim, hidden_dim)
    QuantizedTensor *w3; // (layer, hidden_dim, dim)
    // final rmsnorm
    float* rms_final_weight; // (dim,)
    // (optional) classifier weights for the logits, on the last layer
    QuantizedTensor *wcls;
} TransformerWeights;

typedef struct {
    // current wave of activations
    float *x; // activation at current time stamp (dim,)
    float *xb; // same, but inside a residual branch (dim,)
    float *xb2; // an additional buffer just for convenience (dim,)
    float *hb; // buffer for hidden dimension in the ffn (hidden_dim,)
    float *hb2; // buffer for hidden dimension in the ffn (hidden_dim,)
    QuantizedTensor xq; // quantized x (dim,)
    QuantizedTensor hq; // quantized hb (hidden_dim,)
    float *q; // query (dim,)
    float *k; // key (dim,)
    float *v; // value (dim,)
    float *att; // buffer for scores/attention values (n_heads, seq_len)
    float *logits; // output logits
    // kv cache
    float* key_cache;   // (layer, seq_len, dim)
    float* value_cache; // (layer, seq_len, dim)
} RunState;

typedef struct {
    Config config;
    TransformerWeights weights;
    RunState state;
} Transformer;

void malloc_run_state(RunState* s, Config* p) {
    // we calloc instead of malloc to keep valgrind happy
    int kv_dim = (p->dim * p->n_kv_heads) / p->n_heads;
    s->x = calloc(p->dim, sizeof(float));
    s->xb = calloc(p->dim, sizeof(float));
    s->xb2 = calloc(p->dim, sizeof(float));
    s->hb = calloc(p->hidden_dim, sizeof(float));
    s->hb2 = calloc(p->hidden_dim, sizeof(float));
    s->xq = (QuantizedTensor) {
        .q = calloc(p->dim, sizeof(int8_t)),
        .s = calloc(p->dim, sizeof(float)),
        .hw_tiles = NULL
    };
    s->hq = (QuantizedTensor) {
        .q = calloc(p->hidden_dim, sizeof(int8_t)),
        .s = calloc(p->hidden_dim, sizeof(float)),
        .hw_tiles = NULL
    };
    s->q = calloc(p->dim, sizeof(float));
    s->k = calloc(kv_dim, sizeof(float));
    s->v = calloc(kv_dim, sizeof(float));
    s->att = calloc(p->n_heads * p->seq_len, sizeof(float));
    s->logits = calloc(p->vocab_size, sizeof(float));
    s->key_cache = calloc(p->n_layers * p->seq_len * kv_dim, sizeof(float));
    s->value_cache = calloc(p->n_layers * p->seq_len * kv_dim, sizeof(float));
    // ensure all mallocs went fine
    if (!s->x || !s->xb || !s->xb2 || !s->hb || !s->hb2 || !s->q
     || !s->k || !s->v || !s->att || !s->logits || !s->key_cache
     || !s->value_cache) {
    	xil_printf("malloc failed!\n");
        exit(EXIT_FAILURE);
    }
}

void free_run_state(RunState* s) {
    free(s->x);
    free(s->xb);
    free(s->xb2);
    free(s->hb);
    free(s->hb2);
    free(s->xq.q);
    free(s->xq.s);
    free(s->hq.q);
    free(s->hq.s);
    free(s->q);
    free(s->k);
    free(s->v);
    free(s->att);
    free(s->logits);
    free(s->key_cache);
    free(s->value_cache);
}

// ----------------------------------------------------------------------------
// Quantization functions

void dequantize(QuantizedTensor *qx, float* x, int n) {
    for (int i = 0; i < n; i++) {
        x[i] = qx->q[i] * qx->s[i / GS];
    }
}

void quantize(QuantizedTensor *qx, float* x, int n) {
    int num_groups = n / GS;
    float Q_MAX = 127.0f;

    for (int group = 0; group < num_groups; group++) {

        // find the max absolute value in the current group
        float wmax = 0.0;
        for (int i = 0; i < GS; i++) {
            float val = fabs(x[group * GS + i]);
            if (val > wmax) {
                wmax = val;
            }
        }

        // calculate and write the scaling factor
        if (wmax == 0.0f) {
            qx->s[group] = 1.0f;
            for (int i = 0; i < GS; i++) {
                qx->q[group * GS + i] = 0;
            }
            continue;
        }

        float scale = wmax / Q_MAX;
        qx->s[group] = scale;

        // calculate and write the quantized values
        for (int i = 0; i < GS; i++) {
            float quant_value = x[group * GS + i] / scale; // scale
            int8_t quantized = (int8_t) round(quant_value); // round and clamp
            qx->q[group * GS + i] = quantized;
        }
    }
}

/* initialize `n` x quantized tensor (with `size_each` elements), starting from memory pointed at *ptr */
QuantizedTensor *init_quantized_tensors(void **ptr, int n, int size_each) {
    void *p = *ptr;
    QuantizedTensor *res = malloc(n * sizeof(QuantizedTensor));
    for(int i=0; i<n; i++) {
        /* map quantized int8 values*/
        res[i].q = (int8_t*)p;
        p = (int8_t*)p + size_each;
        /* map scale factors */
        res[i].s = (float*)p;
        p = (float*)p + size_each / GS;
        res[i].hw_tiles = NULL;
        res[i].hw_n = 0;
        res[i].hw_d = 0;
        res[i].hw_tk_tiles = 0;
        res[i].hw_tj_tiles = 0;
    }
    *ptr = p; // advance ptr to current position
    return res;
}

static int ensure_hw_prepacked(QuantizedTensor *w, int n, int d) {
    size_t tk_tiles;
    size_t tj_tiles;
    size_t total_tiles;
    size_t total_elems;
    size_t bytes;
    fix16_t *packed;

    if (!w || n <= 0 || d <= 0) return 0;

    if (w->hw_tiles && w->hw_n == n && w->hw_d == d) {
        return 1;
    }

    if (w->hw_tiles) {
        free(w->hw_tiles);
        w->hw_tiles = NULL;
    }
    w->hw_n = 0;
    w->hw_d = 0;
    w->hw_tk_tiles = 0;
    w->hw_tj_tiles = 0;

    tk_tiles = (size_t)((n + TILE - 1) / TILE);
    tj_tiles = (size_t)((d + TILE - 1) / TILE);
    if (tk_tiles == 0 || tj_tiles == 0) return 0;

    total_tiles = tk_tiles * tj_tiles;
    if (tk_tiles != 0 && (total_tiles / tk_tiles) != tj_tiles) return 0;

    total_elems = total_tiles * (size_t)TILE_ELEMS;
    if (total_tiles != 0 && (total_elems / total_tiles) != (size_t)TILE_ELEMS) return 0;

    bytes = total_elems * sizeof(fix16_t);
    if (total_elems != 0 && (bytes / total_elems) != sizeof(fix16_t)) return 0;

    packed = (fix16_t*)malloc(bytes);
    if (!packed) {
        return 0;
    }
    memset(packed, 0, bytes);

    for (int tj_tile = 0; tj_tile < (int)tj_tiles; tj_tile++) {
        int tj0 = tj_tile * TILE;
        for (int tk_tile = 0; tk_tile < (int)tk_tiles; tk_tile++) {
            int tk0 = tk_tile * TILE;
            fix16_t *tile = packed + (((size_t)tj_tile * tk_tiles + (size_t)tk_tile) * (size_t)TILE_ELEMS);
            int maxk = n - tk0;
            if (maxk > TILE) maxk = TILE;
            if (maxk < 0) maxk = 0;

            for (int j = 0; j < TILE; j++) {
                int out_row = tj0 + j;
                if (out_row >= d) break;
                const int8_t *w_row = &w->q[out_row * n + tk0];
                for (int k = 0; k < maxk; k++) {
                    tile[k * TILE + j] = (fix16_t)((int)w_row[k] * HW_Q_SCALE_INPUT_MUL);
                }
            }
        }
    }

    w->hw_tiles = packed;
    w->hw_n = n;
    w->hw_d = d;
    w->hw_tk_tiles = (int)tk_tiles;
    w->hw_tj_tiles = (int)tj_tiles;
    return 1;
}

static const fix16_t* get_hw_prepacked_tile(const QuantizedTensor *w, int tk, int tj) {
    int tk_tile;
    int tj_tile;
    size_t idx;

    if (!w || !w->hw_tiles) return NULL;
    if (w->hw_n <= 0 || w->hw_d <= 0 || w->hw_tk_tiles <= 0 || w->hw_tj_tiles <= 0) return NULL;
    if ((tk % TILE) != 0 || (tj % TILE) != 0) return NULL;

    tk_tile = tk / TILE;
    tj_tile = tj / TILE;
    if (tk_tile < 0 || tk_tile >= w->hw_tk_tiles) return NULL;
    if (tj_tile < 0 || tj_tile >= w->hw_tj_tiles) return NULL;

    idx = ((size_t)tj_tile * (size_t)w->hw_tk_tiles + (size_t)tk_tile) * (size_t)TILE_ELEMS;
    return &w->hw_tiles[idx];
}

static void free_prepacked_array(QuantizedTensor *arr, int count) {
    if (!arr) return;
    for (int i = 0; i < count; i++) {
        if (arr[i].hw_tiles) {
            free(arr[i].hw_tiles);
            arr[i].hw_tiles = NULL;
        }
        arr[i].hw_n = 0;
        arr[i].hw_d = 0;
        arr[i].hw_tk_tiles = 0;
        arr[i].hw_tj_tiles = 0;
    }
}

static void prepack_hw_tensor_set(QuantizedTensor *arr, int count, int n, int d,
                                  int *ready, int *failed, int *skipped,
                                  size_t *bytes_added) {
    int64_t gemm_ops = (int64_t)n * (int64_t)d;

    if (!arr || count <= 0) return;
    if (!(d < HW_CPU_FALLBACK_D_THRESHOLD && gemm_ops >= HW_MIN_GEMM_OPS)) {
        if (skipped) *skipped += count;
        return;
    }

    for (int i = 0; i < count; i++) {
        int had = (arr[i].hw_tiles && arr[i].hw_n == n && arr[i].hw_d == d);
        if (ensure_hw_prepacked(&arr[i], n, d)) {
            if (ready) (*ready)++;
            if (!had && bytes_added) {
                size_t tiles = (size_t)arr[i].hw_tk_tiles * (size_t)arr[i].hw_tj_tiles;
                *bytes_added += tiles * (size_t)TILE_ELEMS * sizeof(fix16_t);
            }
        } else {
            if (failed) (*failed)++;
        }
    }
}

void memory_map_weights(TransformerWeights *w, Config* p, void* ptr, uint8_t shared_classifier) {
    int head_size = p->dim / p->n_heads;
    // first are the parameters that are kept in fp32 (the rmsnorm (1D) weights)
    float* fptr = (float*) ptr; // cast our pointer to float*
    w->rms_att_weight = fptr;
    fptr += p->n_layers * p->dim;
    w->rms_ffn_weight = fptr;
    fptr += p->n_layers * p->dim;
    w->rms_final_weight = fptr;
    fptr += p->dim;
    // now read all the quantized weights
    ptr = (void*)fptr; // now cast the pointer back to void*
    w->q_tokens = init_quantized_tensors(&ptr, 1, p->vocab_size * p->dim);
    // Keep token embeddings quantized and dequantize on demand to avoid huge heap usage.
    w->token_embedding_table = NULL;
    w->wq = init_quantized_tensors(&ptr, p->n_layers, p->dim * (p->n_heads * head_size));
    w->wk = init_quantized_tensors(&ptr, p->n_layers, p->dim * (p->n_kv_heads * head_size));
    w->wv = init_quantized_tensors(&ptr, p->n_layers, p->dim * (p->n_kv_heads * head_size));
    w->wo = init_quantized_tensors(&ptr, p->n_layers, (p->n_heads * head_size) * p->dim);

    w->w1 = init_quantized_tensors(&ptr, p->n_layers, p->dim * p->hidden_dim);
    w->w2 = init_quantized_tensors(&ptr, p->n_layers, p->hidden_dim * p->dim);
    w->w3 = init_quantized_tensors(&ptr, p->n_layers, p->dim * p->hidden_dim);

    w->wcls = shared_classifier ? w->q_tokens : init_quantized_tensors(&ptr, 1, p->dim * p->vocab_size);
}

void build_transformer(Transformer *t)
{
    const unsigned char *base = _binary_model_bin_start;

    uint32_t magic = *(uint32_t*)(base);
    int version = *(int*)(base + 4);

    if (magic != 0x616b3432) {
        xil_printf("Bad magic\r\n");
        exit(EXIT_FAILURE);
    }

    if (version != 2) {
        xil_printf("Bad version\r\n");
        exit(EXIT_FAILURE);
    }

    // CONFIG STARTS AT OFFSET 8
    memcpy(&t->config, base + 8, sizeof(Config));

    uint8_t shared_classifier =
        *(base + 8 + sizeof(Config));

    memcpy(&GS,
           base + 8 + sizeof(Config) + 1,
           sizeof(int));

    void *weights_ptr = (void *)(base + 0x100);

    memory_map_weights(&t->weights,
                       &t->config,
                       weights_ptr,
                       shared_classifier);

    malloc_run_state(&t->state, &t->config);
}

static void prepack_transformer_hw_weights(Transformer *t) {
    Config *p;
    int dim;
    int kv_dim;
    int hidden_dim;
    int ready = 0;
    int failed = 0;
    int skipped = 0;
    size_t bytes_added = 0;

    if (!t) return;
    if (n_hw <= 0 || GS <= 0) return;

    p = &t->config;
    dim = p->dim;
    kv_dim = (p->dim * p->n_kv_heads) / p->n_heads;
    hidden_dim = p->hidden_dim;

    prepack_hw_tensor_set(t->weights.wq, p->n_layers, dim, dim,
                          &ready, &failed, &skipped, &bytes_added);
    prepack_hw_tensor_set(t->weights.wk, p->n_layers, dim, kv_dim,
                          &ready, &failed, &skipped, &bytes_added);
    prepack_hw_tensor_set(t->weights.wv, p->n_layers, dim, kv_dim,
                          &ready, &failed, &skipped, &bytes_added);
    prepack_hw_tensor_set(t->weights.wo, p->n_layers, dim, dim,
                          &ready, &failed, &skipped, &bytes_added);
    prepack_hw_tensor_set(t->weights.w1, p->n_layers, dim, hidden_dim,
                          &ready, &failed, &skipped, &bytes_added);
    prepack_hw_tensor_set(t->weights.w2, p->n_layers, hidden_dim, dim,
                          &ready, &failed, &skipped, &bytes_added);
    prepack_hw_tensor_set(t->weights.w3, p->n_layers, dim, hidden_dim,
                          &ready, &failed, &skipped, &bytes_added);
    prepack_hw_tensor_set(t->weights.wcls, 1, dim, p->vocab_size,
                          &ready, &failed, &skipped, &bytes_added);

    xil_printf("HW prepack: ready=%d failed=%d skipped=%d added=%lu KB\r\n",
               ready, failed, skipped, (unsigned long)(bytes_added / 1024U));
}


void free_transformer(Transformer* t) {
    // free QuantizedTensors
    free_prepacked_array(t->weights.q_tokens, 1);
    free(t->weights.q_tokens);
    if (t->weights.token_embedding_table) {
        free(t->weights.token_embedding_table);
    }
    free_prepacked_array(t->weights.wq, t->config.n_layers);
    free(t->weights.wq);
    free_prepacked_array(t->weights.wk, t->config.n_layers);
    free(t->weights.wk);
    free_prepacked_array(t->weights.wv, t->config.n_layers);
    free(t->weights.wv);
    free_prepacked_array(t->weights.wo, t->config.n_layers);
    free(t->weights.wo);
    free_prepacked_array(t->weights.w1, t->config.n_layers);
    free(t->weights.w1);
    free_prepacked_array(t->weights.w2, t->config.n_layers);
    free(t->weights.w2);
    free_prepacked_array(t->weights.w3, t->config.n_layers);
    free(t->weights.w3);
    if(t->weights.wcls != t->weights.q_tokens) {
        free_prepacked_array(t->weights.wcls, 1);
        free(t->weights.wcls);
    }
    // free the RunState buffers
    free_run_state(&t->state);
}

// ----------------------------------------------------------------------------
// neural net blocks; the dynamics of the Transformer

void rmsnorm(float* o, float* x, float* weight, int size) {
    // calculate sum of squares
    float ss = 0.0f;
    for (int j = 0; j < size; j++) {
        ss += x[j] * x[j];
    }
    ss /= size;
    ss += 1e-5f;
    ss = 1.0f / sqrtf(ss);
    // normalize and scale
    for (int j = 0; j < size; j++) {
        o[j] = weight[j] * (ss * x[j]);
    }
}

void softmax(float* x, int size) {
    // find max value (for numerical stability)
    float max_val = x[0];
    for (int i = 1; i < size; i++) {
        if (x[i] > max_val) {
            max_val = x[i];
        }
    }
    // exp and sum
    float sum = 0.0f;
    for (int i = 0; i < size; i++) {
        x[i] = expf(x[i] - max_val);
        sum += x[i];
    }
    // normalize
    for (int i = 0; i < size; i++) {
        x[i] /= sum;
    }
}

static void matmul_cpu(float* xout, QuantizedTensor *x, QuantizedTensor *w, int n, int d) {
    // W (d,n) @ x (n,) -> xout (d,)
    for (int i = 0; i < d; i++) {
        float val = 0.0f;
        int32_t ival = 0;
        int in = i * n;
        for (int j = 0; j <= n - GS; j += GS) {
            for (int k = 0; k < GS; k++) {
                ival += ((int32_t)x->q[j + k]) * ((int32_t)w->q[in + j + k]);
            }
            val += ((float)ival) * w->s[(in + j) / GS] * x->s[j / GS];
            ival = 0;
        }
        xout[i] = val;
    }
}

static void matmul_hw(float* xout, QuantizedTensor *x, QuantizedTensor *w, int n, int d) {
    if (GS <= 0 || n_hw <= 0) {
        matmul_cpu(xout, x, w, n, d);
        return;
    }

    int lanes = n_hw;
    u32 lane_slot_bytes = BRAM1_SLOT_BYTES;
    if (BRAM2_SLOT_BYTES < lane_slot_bytes) lane_slot_bytes = BRAM2_SLOT_BYTES;
    if (BRAM0_SLOT_BYTES < TILE_BYTES || lane_slot_bytes < TILE_BYTES) {
        matmul_cpu(xout, x, w, n, d);
        return;
    }
    int max_slots = (int)(lane_slot_bytes / TILE_BYTES);
    if (lanes > max_slots) lanes = max_slots;
    if (lanes > MAX_MM) lanes = MAX_MM;
    if (lanes <= 0) {
        matmul_cpu(xout, x, w, n, d);
        return;
    }

    memset(xout, 0, (size_t)d * sizeof(float));
    int has_prepack = (w && w->hw_tiles && w->hw_n == n && w->hw_d == d);

    /* Program static lane addresses once: A@BRAM0+0, B/C lane slots, n_size=TILE. */
    for (int lane = 0; lane < lanes; lane++) {
        if (!mm_lane_cfg_ready[lane]) {
            u32 off = (u32)(lane * TILE_BYTES);
            XMatmul_Set_A_V(&mm_hw[lane], bram_base[0]);
            XMatmul_Set_B_V(&mm_hw[lane], bram_base[1] + off);
            XMatmul_Set_C_V(&mm_hw[lane], bram_base[2] + off);
            XMatmul_Set_n_size_V(&mm_hw[lane], TILE);
            mm_lane_cfg_ready[lane] = 1;
        }
    }

    /* Keep chunks within one quantization group so one x/w scale applies. */
    for (int tk = 0; tk < n; ) {
        int bk = (tk + TILE <= n) ? TILE : (n - tk);
        int remain_in_group = GS - (tk % GS);
        if (bk > remain_in_group) bk = remain_in_group;
        if (bk <= 0) break;

        int xg = tk / GS;
        float xs = x->s[xg];
        fix16_t *tile_A = tile_A_bank[0];
        memset(tile_A, 0, TILE_ELEMS * sizeof(fix16_t));
        for (int k = 0; k < bk; k++) {
            tile_A[k] = (fix16_t)((int)x->q[tk + k] * HW_Q_SCALE_INPUT_MUL);
        }
        /* A tile is shared by all lanes for this tk chunk. */
        bram_write(0, 0, tile_A, TILE_ELEMS);

        for (int tj_base = 0; tj_base < d; tj_base += lanes * TILE) {
            int lane_tj[MAX_MM];
            int lane_bn[MAX_MM];
            int active = 0;

            for (int lane = 0; lane < lanes; lane++) {
                int tj = tj_base + lane * TILE;
                if (tj >= d) break;

                int bn = (tj + TILE <= d) ? TILE : (d - tj);
                u32 off = (u32)(lane * TILE_BYTES);
                int b_ready = 0;

                if (has_prepack) {
                    const fix16_t *tile_pre = get_hw_prepacked_tile(w, tk, tj);
                    if (tile_pre) {
                        if (bk == TILE) {
                            bram_write(1, off, tile_pre, TILE_ELEMS);
                            b_ready = 1;
                        } else {
                            fix16_t *tile_B = tile_B_bank[lane];
                            memcpy(tile_B, tile_pre, TILE_ELEMS * sizeof(fix16_t));
                            memset(tile_B + bk * TILE, 0, (TILE - bk) * TILE * sizeof(fix16_t));
                            bram_write(1, off, tile_B, TILE_ELEMS);
                            b_ready = 1;
                        }
                    }
                }

                if (!b_ready) {
                    fix16_t *tile_B = tile_B_bank[lane];
                    memset(tile_B, 0, TILE_ELEMS * sizeof(fix16_t));
                    for (int j = 0; j < bn; j++) {
                        int out_row = tj + j;
                        int w_idx = out_row * n + tk;
                        const int8_t *w_row = &w->q[w_idx];
                        for (int k = 0; k < bk; k++) {
                            tile_B[k * TILE + j] =
                                (fix16_t)((int)w_row[k] * HW_Q_SCALE_INPUT_MUL);
                        }
                    }
                    bram_write(1, off, tile_B, TILE_ELEMS);
                }

                if (!hls_tile_mm_start(lane)) {
                    matmul_cpu(xout, x, w, n, d);
                    return;
                }

                lane_tj[lane] = tj;
                lane_bn[lane] = bn;
                active++;
            }

            for (int lane = 0; lane < active; lane++) {
                while (!hls_tile_mm_done(lane)) {
                    for (volatile int spin = 0; spin < HW_DONE_POLL_BACKOFF; spin++) { }
                }
            }

            for (int lane = 0; lane < active; lane++) {
                u32 off = (u32)(lane * TILE_BYTES);
                fix16_t *tile_C = tile_C_bank[lane];
                bram_read(2, off, tile_C, TILE_ELEMS);
                mm_call_count++;

                int tj = lane_tj[lane];
                int bn = lane_bn[lane];
                for (int j = 0; j < bn; j++) {
                    int out_row = tj + j;
                    int w_idx0 = out_row * n + tk;
                    int wg = w_idx0 / GS;
                    float ws = w->s[wg];
                    float dot_q = ((float)tile_C[j]) * HW_QDOT_OUTPUT_MUL;
                    xout[out_row] += dot_q * xs * ws;
                }
            }
        }

        tk += bk;
    }
}

void matmul(float* xout, QuantizedTensor *x, QuantizedTensor *w, int n, int d) {
    int64_t gemm_ops = (int64_t)n * (int64_t)d;
    if (n_hw > 0 && GS > 0 &&
        d < HW_CPU_FALLBACK_D_THRESHOLD &&
        gemm_ops >= HW_MIN_GEMM_OPS) {
        matmul_hw(xout, x, w, n, d);
    } else {
        matmul_cpu(xout, x, w, n, d);
    }
}

static int hw_matmul_selftest(void) {
    if (n_hw <= 0 || GS <= 0) return 1;

    const int n = GS * 2;
    const int d = 8;
    const int x_groups = n / GS;
    const int w_groups = (d * n) / GS;

    QuantizedTensor xq = {0};
    QuantizedTensor wq = {0};
    float out_cpu[d];
    float out_hw[d];
    unsigned int rng = 1234567u;
    float max_err = 0.0f;
    int saved_calls = mm_call_count;

    xq.q = (int8_t*)malloc(n * sizeof(int8_t));
    xq.s = (float*)malloc(x_groups * sizeof(float));
    wq.q = (int8_t*)malloc(d * n * sizeof(int8_t));
    wq.s = (float*)malloc(w_groups * sizeof(float));
    if (!xq.q || !xq.s || !wq.q || !wq.s) {
        free(xq.q); free(xq.s); free(wq.q); free(wq.s);
        return 0;
    }

    for (int i = 0; i < n; i++) {
        rng = rng * 1664525u + 1013904223u;
        xq.q[i] = (int8_t)((rng >> 24) - 128);
    }
    for (int g = 0; g < x_groups; g++) {
        rng = rng * 1664525u + 1013904223u;
        xq.s[g] = 0.005f + (float)(rng & 0xFF) / 12000.0f;
    }

    for (int i = 0; i < d * n; i++) {
        rng = rng * 1664525u + 1013904223u;
        wq.q[i] = (int8_t)((rng >> 24) - 128);
    }
    for (int g = 0; g < w_groups; g++) {
        rng = rng * 1664525u + 1013904223u;
        wq.s[g] = 0.005f + (float)(rng & 0xFF) / 12000.0f;
    }

    matmul_cpu(out_cpu, &xq, &wq, n, d);
    matmul_hw(out_hw, &xq, &wq, n, d);

    for (int i = 0; i < d; i++) {
        float err = fabsf(out_cpu[i] - out_hw[i]);
        if (err > max_err) max_err = err;
    }

    free(xq.q); free(xq.s); free(wq.q); free(wq.s);
    mm_call_count = saved_calls;

    return (max_err <= HW_SELFTEST_MAX_ERR);
}

float* forward(Transformer* transformer, int token, int pos) {

    // a few convenience variables
    Config* p = &transformer->config;
    TransformerWeights* w = &transformer->weights;
    RunState* s = &transformer->state;
    float *x = s->x;
    int dim = p->dim;
    int kv_dim = (p->dim * p->n_kv_heads) / p->n_heads;
    int kv_mul = p->n_heads / p->n_kv_heads; // integer multiplier of the kv sharing in multiquery
    int hidden_dim =  p->hidden_dim;
    int head_size = dim / p->n_heads;

    // copy/dequantize token embedding into x
    if (w->token_embedding_table) {
        memcpy(x, w->token_embedding_table + token * dim, dim * sizeof(float));
    } else {
        int base = token * dim;
        for (int i = 0; i < dim; i++) {
            int idx = base + i;
            x[i] = (float)w->q_tokens->q[idx] * w->q_tokens->s[idx / GS];
        }
    }

    // forward all the layers
    for(int l = 0; l < p->n_layers; l++) {

        // attention rmsnorm
        rmsnorm(s->xb, x, w->rms_att_weight + l*dim, dim);

        // qkv matmuls for this position
        quantize(&s->xq, s->xb, dim);
        matmul(s->q, &s->xq, w->wq + l, dim, dim);
        matmul(s->k, &s->xq, w->wk + l, dim, kv_dim);
        matmul(s->v, &s->xq, w->wv + l, dim, kv_dim);

        // RoPE relative positional encoding: complex-valued rotate q and k in each head
        for (int i = 0; i < dim; i+=2) {
            int head_dim = i % head_size;
            float freq = 1.0f / powf(10000.0f, head_dim / (float)head_size);
            float val = pos * freq;
            float fcr = cosf(val);
            float fci = sinf(val);
            int rotn = i < kv_dim ? 2 : 1; // how many vectors? 2 = q & k, 1 = q only
            for (int v = 0; v < rotn; v++) {
                float* vec = v == 0 ? s->q : s->k; // the vector to rotate (query or key)
                float v0 = vec[i];
                float v1 = vec[i+1];
                vec[i]   = v0 * fcr - v1 * fci;
                vec[i+1] = v0 * fci + v1 * fcr;
            }
        }

        // save key,value at this time step (pos) to our kv cache
        int loff = l * p->seq_len * kv_dim; // kv cache layer offset for convenience
        float* key_cache_row = s->key_cache + loff + pos * kv_dim;
        float* value_cache_row = s->value_cache + loff + pos * kv_dim;
        memcpy(key_cache_row, s->k, kv_dim * sizeof(*key_cache_row));
        memcpy(value_cache_row, s->v, kv_dim * sizeof(*value_cache_row));

        // multihead attention. iterate over all heads
        int h;
        for (h = 0; h < p->n_heads; h++) {
            // get the query vector for this head
            float* q = s->q + h * head_size;
            // attention scores for this head
            float* att = s->att + h * p->seq_len;
            // iterate over all timesteps, including the current one
            for (int t = 0; t <= pos; t++) {
                // get the key vector for this head and at this timestep
                float* k = s->key_cache + loff + t * kv_dim + (h / kv_mul) * head_size;
                // calculate the attention score as the dot product of q and k
                float score = 0.0f;
                for (int i = 0; i < head_size; i++) {
                    score += q[i] * k[i];
                }
                score /= sqrtf(head_size);
                // save the score to the attention buffer
                att[t] = score;
            }

            // softmax the scores to get attention weights, from 0..pos inclusively
            softmax(att, pos + 1);

            // weighted sum of the values, store back into xb
            float* xb = s->xb + h * head_size;
            memset(xb, 0, head_size * sizeof(float));
            for (int t = 0; t <= pos; t++) {
                // get the value vector for this head and at this timestep
                float* v = s->value_cache + loff + t * kv_dim + (h / kv_mul) * head_size;
                // get the attention weight for this timestep
                float a = att[t];
                // accumulate the weighted value into xb
                for (int i = 0; i < head_size; i++) {
                    xb[i] += a * v[i];
                }
            }
        }

        // final matmul to get the output of the attention
        quantize(&s->xq, s->xb, dim);
        matmul(s->xb2, &s->xq, w->wo + l, dim, dim);

        // residual connection back into x
        for (int i = 0; i < dim; i++) {
            x[i] += s->xb2[i];
        }

        // ffn rmsnorm
        rmsnorm(s->xb, x, w->rms_ffn_weight + l*dim, dim);

        // Now for FFN in PyTorch we have: self.w2(F.silu(self.w1(x)) * self.w3(x))
        // first calculate self.w1(x) and self.w3(x)
        quantize(&s->xq, s->xb, dim);
        matmul(s->hb, &s->xq, w->w1 + l, dim, hidden_dim);
        matmul(s->hb2, &s->xq, w->w3 + l, dim, hidden_dim);

        // SwiGLU non-linearity
        for (int i = 0; i < hidden_dim; i++) {
            float val = s->hb[i];
            // silu(x)=x*σ(x), where σ(x) is the logistic sigmoid
            val *= (1.0f / (1.0f + expf(-val)));
            // elementwise multiply with w3(x)
            val *= s->hb2[i];
            s->hb[i] = val;
        }

        // final matmul to get the output of the ffn
        quantize(&s->hq, s->hb, hidden_dim);
        matmul(s->xb, &s->hq, w->w2 + l, hidden_dim, dim);

        // residual connection
        for (int i = 0; i < dim; i++) {
            x[i] += s->xb[i];
        }
    }

    // final rmsnorm
    rmsnorm(x, x, w->rms_final_weight, dim);

    // classifier into logits
    quantize(&s->xq, x, dim);
    matmul(s->logits, &s->xq, w->wcls, dim, p->vocab_size);
    return s->logits;
}

// ----------------------------------------------------------------------------
// The Byte Pair Encoding (BPE) Tokenizer that translates strings <-> tokens

typedef struct {
    char *str;
    int id;
} TokenIndex;

typedef struct {
    char** vocab;
    float* vocab_scores;
    TokenIndex *sorted_vocab;
    int vocab_size;
    unsigned int max_token_length;
    unsigned char byte_pieces[512]; // stores all single-byte strings
} Tokenizer;

int compare_tokens(const void *a, const void *b) {
    return strcmp(((TokenIndex*)a)->str, ((TokenIndex*)b)->str);
}

void build_tokenizer(Tokenizer* t, int vocab_size) {
    t->vocab_size = vocab_size;
    t->vocab = malloc(vocab_size * sizeof(char*));
    t->vocab_scores = malloc(vocab_size * sizeof(float));
    t->sorted_vocab = NULL;

    unsigned char* data = _binary_tokenizer_bin_start;
    t->max_token_length = *(int*)data; data += sizeof(int);

    for (int i = 0; i < vocab_size; i++) {
        t->vocab_scores[i] = *(float*)data; data += sizeof(float);
        int len = *(int*)data; data += sizeof(int);
        t->vocab[i] = malloc(len + 1);
        memcpy(t->vocab[i], data, len);
        t->vocab[i][len] = '\0';
        data += len;
    }
}


void free_tokenizer(Tokenizer* t) {
    for (int i = 0; i < t->vocab_size; i++) { free(t->vocab[i]); }
    free(t->vocab);
    free(t->vocab_scores);
    free(t->sorted_vocab);
}

char* decode(Tokenizer* t, int prev_token, int token) {
    char *piece = t->vocab[token];
    // following BOS (1) token, sentencepiece decoder strips any leading whitespace (see PR #89)
    if (prev_token == 1 && piece[0] == ' ') { piece++; }
    // careful, some tokens designate raw bytes, and look like e.g. '<0x01>'
    // parse this and convert and return the actual byte
    unsigned char byte_val;
    if (sscanf(piece, "<0x%02hhX>", &byte_val) == 1) {
        piece = (char*)t->byte_pieces + byte_val * 2;
    }
    return piece;
}

void safe_printf(char *piece) {
    // piece might be a raw byte token, and we only want to print printable chars or whitespace
    // because some of the other bytes can be various control codes, backspace, etc.
    if (piece == NULL) { return; }
    if (piece[0] == '\0') { return; }
    if (piece[1] == '\0') {
        unsigned char byte_val = piece[0];
        if (!(isprint(byte_val) || isspace(byte_val))) {
            return; // bad byte, don't print it
        }
    }
    xil_printf("%s", piece);
}

int str_lookup(char *str, TokenIndex *sorted_vocab, int vocab_size) {
    // efficiently find the perfect match for str in vocab, return its index or -1 if not found
    TokenIndex tok = { .str = str }; // acts as the key to search for
    TokenIndex *res = bsearch(&tok, sorted_vocab, vocab_size, sizeof(TokenIndex), compare_tokens);
    return res != NULL ? res->id : -1;
}

void encode(Tokenizer* t, char *text, int8_t bos, int8_t eos, int *tokens, int *n_tokens) {
    // encode the string text (input) into an upper-bound preallocated tokens[] array
    // bos != 0 means prepend the BOS token (=1), eos != 0 means append the EOS token (=2)
    if (text == NULL) { xil_printf("cannot encode NULL text\n"); exit(EXIT_FAILURE); }

    if (t->sorted_vocab == NULL) {
        // lazily malloc and sort the vocabulary
        t->sorted_vocab = malloc(t->vocab_size * sizeof(TokenIndex));
        for (int i = 0; i < t->vocab_size; i++) {
            t->sorted_vocab[i].str = t->vocab[i];
            t->sorted_vocab[i].id = i;
        }
        qsort(t->sorted_vocab, t->vocab_size, sizeof(TokenIndex), compare_tokens);
    }

    // create a temporary buffer that will store merge candidates of always two consecutive tokens
    // *2 for concat, +1 for null terminator +2 for UTF8 (in case max_token_length is 1)
    char* str_buffer = malloc((t->max_token_length*2 +1 +2) * sizeof(char));
    size_t str_len = 0;

    // start at 0 tokens
    *n_tokens = 0;

    // add optional BOS (=1) token, if desired
    if (bos) tokens[(*n_tokens)++] = 1;

    // add_dummy_prefix is true by default
    // so prepend a dummy prefix token to the input string, but only if text != ""
    // TODO: pretty sure this isn't correct in the general case but I don't have the
    // energy to read more of the sentencepiece code to figure out what it's doing
    if (text[0] != '\0') {
        int dummy_prefix = str_lookup(" ", t->sorted_vocab, t->vocab_size);
        tokens[(*n_tokens)++] = dummy_prefix;
    }

    // Okay UTF-8 time. This will get messy. Here is the reference from Wikipedia:
    // Code point ↔ UTF-8 conversion
    // First code point	Last code point	Byte 1	Byte 2	Byte 3	Byte 4
    // U+0000	U+007F	    0xxxxxxx
    // U+0080	U+07FF	    110xxxxx	10xxxxxx
    // U+0800	U+FFFF	    1110xxxx	10xxxxxx	10xxxxxx
    // U+10000	U+10FFFF    11110xxx	10xxxxxx	10xxxxxx	10xxxxxx

    // process the raw (UTF-8) byte sequence of the input string
    for (char *c = text; *c != '\0'; c++) {

        // reset buffer if the current byte is ASCII or a leading byte
        // 0xC0 is 11000000, so (*c & 0xC0) keeps the first 2 bits and zeros the rest
        // 0x80 is 10000000
        // in UTF-8, all continuation bytes start with "10" in first two bits
        // so in English this is: "if this byte is not a continuation byte"
        if ((*c & 0xC0) != 0x80) {
            // this byte must be either a leading byte (11...) or an ASCII char (0x...)
            // => reset our location, as we're starting a new UTF-8 codepoint
            str_len = 0;
        }

        // append the current byte to the buffer
        str_buffer[str_len++] = *c; // ++ is post-increment, incremented after this line
        str_buffer[str_len] = '\0';

        // while the next character is a continuation byte, continue appending
        // but if there are too many of them, just stop to avoid overruning str_buffer size.
        if ((*(c+1) & 0xC0) == 0x80 && str_len < 4) {
            continue;
        }

        // ok c+1 is not a continuation byte, so we've read in a full codepoint
        int id = str_lookup(str_buffer, t->sorted_vocab, t->vocab_size);

        if (id != -1) {
            // we found this codepoint in vocab, add it as a token
            tokens[(*n_tokens)++] = id;
        } else {
            // byte_fallback encoding: just encode each byte as a token
            // +3 is here because the first 3 vocab elements are <unk>, <s>, </s>
            // so the individual bytes only start at index 3
            for (int i=0; i < str_len; i++) {
                tokens[(*n_tokens)++] = (unsigned char)str_buffer[i] + 3;
            }
        }
        str_len = 0; // protect against a sequence of stray UTF8 continuation bytes
    }

    // merge the best consecutive pair each iteration, according the scores in vocab_scores
    while (1) {
        float best_score = -1e10;
        int best_id = -1;
        int best_idx = -1;

        for (int i=0; i < (*n_tokens-1); i++) {
            // check if we can merge the pair (tokens[i], tokens[i+1])
            sprintf(str_buffer, "%s%s", t->vocab[tokens[i]], t->vocab[tokens[i+1]]);
            int id = str_lookup(str_buffer, t->sorted_vocab, t->vocab_size);
            if (id != -1 && t->vocab_scores[id] > best_score) {
                // this merge pair exists in vocab! record its score and position
                best_score = t->vocab_scores[id];
                best_id = id;
                best_idx = i;
            }
        }

        if (best_idx == -1) {
            break; // we couldn't find any more pairs to merge, so we're done
        }

        // merge the consecutive pair (best_idx, best_idx+1) into new token best_id
        tokens[best_idx] = best_id;
        // delete token at position best_idx+1, shift the entire sequence back 1
        for (int i = best_idx+1; i < (*n_tokens-1); i++) {
            tokens[i] = tokens[i+1];
        }
        (*n_tokens)--; // token length decreased
    }

    // add optional EOS (=2) token, if desired
    if (eos) tokens[(*n_tokens)++] = 2;

    free(str_buffer);
}

// ----------------------------------------------------------------------------
// The Sampler, which takes logits and returns a sampled token
// sampling can be done in a few ways: greedy argmax, sampling, top-p sampling

typedef struct {
    float prob;
    int index;
} ProbIndex; // struct used when sorting probabilities during top-p sampling

typedef struct {
    int vocab_size;
    ProbIndex* probindex; // buffer used in top-p sampling
    float temperature;
    float topp;
    unsigned long long rng_state;
} Sampler;

int sample_argmax(float* probabilities, int n) {
    // return the index that has the highest probability
    int max_i = 0;
    float max_p = probabilities[0];
    for (int i = 1; i < n; i++) {
        if (probabilities[i] > max_p) {
            max_i = i;
            max_p = probabilities[i];
        }
    }
    return max_i;
}

int sample_mult(float* probabilities, int n, float coin) {
    // sample index from probabilities (they must sum to 1!)
    // coin is a random number in [0, 1), usually from random_f32()
    float cdf = 0.0f;
    for (int i = 0; i < n; i++) {
        cdf += probabilities[i];
        if (coin < cdf) {
            return i;
        }
    }
    return n - 1; // in case of rounding errors
}

int compare(const void* a, const void* b) {
    ProbIndex* a_ = (ProbIndex*) a;
    ProbIndex* b_ = (ProbIndex*) b;
    if (a_->prob > b_->prob) return -1;
    if (a_->prob < b_->prob) return 1;
    return 0;
}

int sample_topp(float* probabilities, int n, float topp, ProbIndex* probindex, float coin) {
    // top-p sampling (or "nucleus sampling") samples from the smallest set of
    // tokens that exceed probability topp. This way we never sample tokens that
    // have very low probabilities and are less likely to go "off the rails".
    // coin is a random number in [0, 1), usually from random_f32()

    int n0 = 0;
    // quicksort indices in descending order of probabilities
    // values smaller than (1 - topp) / (n - 1) cannot be part of the result
    // so for efficiency we crop these out as candidates before sorting
    const float cutoff = (1.0f - topp) / (n - 1);
    for (int i = 0; i < n; i++) {
        if (probabilities[i] >= cutoff) {
            probindex[n0].index = i;
            probindex[n0].prob = probabilities[i];
            n0++;
        }
    }
    qsort(probindex, n0, sizeof(ProbIndex), compare);

    // truncate the list where cumulative probability exceeds topp
    float cumulative_prob = 0.0f;
    int last_idx = n0 - 1; // in case of rounding errors consider all elements
    for (int i = 0; i < n0; i++) {
        cumulative_prob += probindex[i].prob;
        if (cumulative_prob > topp) {
            last_idx = i;
            break; // we've exceeded topp by including last_idx
        }
    }

    // sample from the truncated list
    float r = coin * cumulative_prob;
    float cdf = 0.0f;
    for (int i = 0; i <= last_idx; i++) {
        cdf += probindex[i].prob;
        if (r < cdf) {
            return probindex[i].index;
        }
    }
    return probindex[last_idx].index; // in case of rounding errors
}

void build_sampler(Sampler* sampler, int vocab_size, float temperature, float topp, unsigned long long rng_seed) {
    sampler->vocab_size = vocab_size;
    sampler->temperature = temperature;
    sampler->topp = topp;
    sampler->rng_state = rng_seed;
    // buffer only used with nucleus sampling; may not need but it's ~small
    sampler->probindex = malloc(sampler->vocab_size * sizeof(ProbIndex));
}

void free_sampler(Sampler* sampler) {
    free(sampler->probindex);
}

unsigned int random_u32(unsigned long long *state) {
    // xorshift rng: https://en.wikipedia.org/wiki/Xorshift#xorshift.2A
    *state ^= *state >> 12;
    *state ^= *state << 25;
    *state ^= *state >> 27;
    return (*state * 0x2545F4914F6CDD1Dull) >> 32;
}
float random_f32(unsigned long long *state) { // random float32 in [0,1)
    return (random_u32(state) >> 8) / 16777216.0f;
}

int sample(Sampler* sampler, float* logits) {
    // sample the token given the logits and some hyperparameters
    int next;
    if (sampler->temperature == 0.0f) {
        // greedy argmax sampling: take the token with the highest probability
        next = sample_argmax(logits, sampler->vocab_size);
    } else {
        // apply the temperature to the logits
        for (int q=0; q<sampler->vocab_size; q++) { logits[q] /= sampler->temperature; }
        // apply softmax to the logits to get the probabilities for next token
        softmax(logits, sampler->vocab_size);
        // flip a (float) coin (this is our source of entropy for sampling)
        float coin = random_f32(&sampler->rng_state);
        // we sample from this distribution to get the next token
        if (sampler->topp <= 0 || sampler->topp >= 1) {
            // simply sample from the predicted probability distribution
            next = sample_mult(logits, sampler->vocab_size, coin);
        } else {
            // top-p (nucleus) sampling, clamping the least likely tokens to zero
            next = sample_topp(logits, sampler->vocab_size, sampler->topp, sampler->probindex, coin);
        }
    }
    return next;
}

// ----------------------------------------------------------------------------
// utilities: time

uint64_t time_in_ms() {
    XTime t;
    XTime_GetTime(&t);
    return (uint64_t)(t / (COUNTS_PER_SECOND / 1000));
}

// ----------------------------------------------------------------------------
// generation loop

typedef struct {
    int prompt_len;
    int gen_tokens;
    uint64_t cycles;
    uint64_t us;
    uint32_t mtok_per_sec;
} GenMetrics;

static GenMetrics generate_one(Transformer *transformer,
                               Tokenizer *tokenizer,
                               Sampler *sampler,
                               const char *prompt,
                               int max_gen_tokens) {
    GenMetrics m = {0};
    int alloc_tokens = (int)strlen(prompt) * 2 + 16;
    int *prompt_tokens = (int*)malloc(alloc_tokens * sizeof(int));
    int num_prompt_tokens = 0;
    int token, next, pos, gen_count;
    XTime t_start, t_end;

    if (!prompt_tokens) {
        xil_printf("malloc failed for prompt_tokens\r\n");
        return m;
    }

    encode(tokenizer, (char*)prompt, 1, 0, prompt_tokens, &num_prompt_tokens);
    if (num_prompt_tokens < 1) {
        xil_printf("encode failed: empty prompt tokenization\r\n");
        free(prompt_tokens);
        return m;
    }

    token = prompt_tokens[0];
    pos = 0;
    gen_count = 0;
    XTime_GetTime(&t_start);

    while (pos < transformer->config.seq_len - 1) {
        float *logits = forward(transformer, token, pos);
        if (pos < num_prompt_tokens - 1) {
            next = prompt_tokens[pos + 1];
        } else {
            next = sample(sampler, logits);
            if (next == 1 || next == 2) break;  /* BOS/EOS */
            safe_printf(decode(tokenizer, token, next));
            gen_count++;
            if (gen_count >= max_gen_tokens) {
                token = next;
                pos++;
                break;
            }
        }
        token = next;
        pos++;
    }

    XTime_GetTime(&t_end);

    m.prompt_len = num_prompt_tokens;
    m.gen_tokens = gen_count;
    m.cycles = (uint64_t)(t_end - t_start);
    m.us = (COUNTS_PER_SECOND > 0) ? m.cycles / (COUNTS_PER_SECOND / 1000000ULL) : 0;
    {
        int total_tokens = m.prompt_len + m.gen_tokens;
        m.mtok_per_sec = (m.us > 0) ? (uint32_t)(((uint64_t)total_tokens * 1000000000ULL) / m.us) : 0;
    }

    free(prompt_tokens);
    return m;
}

// ----------------------------------------------------------------------------
// Main entry

int main(void) {
    int r;
    int detected = 0;
    int last_prompt_len = 0;
    const char *prompt = "Once upon a time, there was a";
    const float temperature = DECODING_TEMPERATURE;
    const float topp = DECODING_TOPP;
    const unsigned long long rng_seed = 42ULL;

    xil_printf("\r\n");
    xil_printf("============================================================\r\n");
    xil_printf("  TinyStories-15M Inference Benchmark\r\n");
    xil_printf("  ZedBoard Zynq-7020 - LLM Q80 reference path\r\n");
    xil_printf("============================================================\r\n");

#ifdef XPAR_XMATMUL_NUM_INSTANCES
    detected = XPAR_XMATMUL_NUM_INSTANCES;
#endif
    xil_printf("Detected %d matmul instances\r\n", detected);
    if (detected > 0 && init_mm_hw(detected) == 0) {
        xil_printf("OK: %d matmul HW instances initialized\r\n", n_hw);
    } else if (detected > 0) {
        xil_printf("WARNING: matmul HW unavailable, CPU fallback enabled\r\n");
    } else {
        xil_printf("No matmul HW detected, CPU fallback enabled\r\n");
    }
#if FORCE_CPU_MATMUL
    n_hw = 0;
    xil_printf("FORCE_CPU_MATMUL=1 -> HW matmul disabled\r\n");
#endif

    Transformer transformer;
    build_transformer(&transformer);
    xil_printf("Model loaded: dim=%d, layers=%d, heads=%d, ffn=%d, seq=%d, vocab=%d\r\n",
               transformer.config.dim, transformer.config.n_layers,
               transformer.config.n_heads, transformer.config.hidden_dim,
               transformer.config.seq_len, transformer.config.vocab_size);

#if HW_SELFTEST_ENABLE
    if (n_hw > 0) {
        if (!hw_matmul_selftest()) {
            xil_printf("WARNING: HW matmul self-test failed -> CPU fallback enabled\r\n");
            n_hw = 0;
        } else {
            xil_printf("HW matmul self-test passed\r\n");
        }
    }
#endif

    if (n_hw > 0) {
        prepack_transformer_hw_weights(&transformer);
    }

    Tokenizer tokenizer;
    build_tokenizer(&tokenizer, transformer.config.vocab_size);
    Sampler sampler;
    build_sampler(&sampler, transformer.config.vocab_size, temperature, topp, rng_seed);

    xil_printf("Weights/tokenizer initialized (Q80 model + tokenizer.bin)\r\n");
    xil_printf("\r\nPrompt: %s\r\n", prompt);
    xil_printf("\r\n--- Generated Story ---\r\n");

    xil_printf("DSE_CSV_BEGIN\r\n");
    xil_printf("run,num_matmul,prompt_len,gen_tokens,inference_cycles,inference_us,matmul_calls,mtokens_per_sec\r\n");

    for (r = 0; r < NUM_RUNS; r++) {
        mm_call_count = 0;
        GenMetrics m = generate_one(&transformer, &tokenizer, &sampler, prompt, NUM_TOKENS);
        last_prompt_len = m.prompt_len;
        xil_printf("\r\n--- End of Story ---\r\n");
        xil_printf("%d,%d,%d,%d,%lu,%lu,%d,%lu\r\n",
                   r, n_hw, m.prompt_len, m.gen_tokens,
                   (unsigned long)m.cycles, (unsigned long)m.us,
                   mm_call_count, (unsigned long)m.mtok_per_sec);
    }

    xil_printf("DSE_CSV_END\r\n");
    xil_printf("\r\n============================================================\r\n");
    xil_printf("  Done. %d runs x (%d+%d) tokens\r\n", NUM_RUNS, last_prompt_len, NUM_TOKENS);
    xil_printf("============================================================\r\n");

    free_sampler(&sampler);
    free_tokenizer(&tokenizer);
    free_transformer(&transformer);

    return 0;
}

