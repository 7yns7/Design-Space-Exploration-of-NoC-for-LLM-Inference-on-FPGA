#!/usr/bin/env python3
"""
Convert stories15M.pt -> INT8 C arrays + scale floats for embedding in SDK.
Outputs:
  - dse/sw/tinyllm_app/src/weights_data.c
  - dse/sw/tinyllm_app/src/weights_data.h

Notes:
  - Quantization: per-tensor symmetric int8 with scale = max(abs(t))/127
  - Output arrays names chosen to match tinyllm_inference.c usage
"""
import os
import torch
import numpy as np

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
MODEL_PTH = os.path.join(ROOT, '..', 'stories15M.pt')
OUT_C = os.path.join(ROOT, '..', 'dse', 'sw', 'tinyllm_app', 'src', 'weights_data.c')
OUT_H = os.path.join(ROOT, '..', 'dse', 'sw', 'tinyllm_app', 'src', 'weights_data.h')

print('Loading', MODEL_PTH)
sd = torch.load(MODEL_PTH, map_location='cpu')
model = sd['model']

# helper

def qint8(tensor: torch.Tensor):
    arr = tensor.detach().cpu().numpy().astype(np.float32)
    mx = float(np.abs(arr).max())
    if mx == 0:
        scale = 1.0
    else:
        scale = mx / 127.0
    q = np.round(arr / scale).astype(np.int8)
    return q, float(scale)


def write_array(f, name, arr, line_len=12):
    # arr is 1D numpy int8 or float32
    f.write(f'const int8_t {name}[] = {{\n')
    for i in range(0, arr.size, line_len):
        chunk = arr.flat[i:i+line_len]
        f.write('  ' + ', '.join(str(int(x)) for x in chunk) + ',\n')
    f.write('};\n\n')


def write_float_array(f, name, arr, line_len=8):
    f.write(f'const float {name}[] = {{\n')
    for i in range(0, arr.size, line_len):
        chunk = arr.flat[i:i+line_len]
        f.write('  ' + ', '.join(f'{float(x):.6e}' for x in chunk) + ',\n')
    f.write('};\n\n')

# Extract and quantize
outputs = {}
scales = {}

# tok_embeddings.weight -> shape [32000, 288]
print('Converting tok_embeddings.weight')
tok_emb = model['tok_embeddings.weight']
qtok, stok = qint8(tok_emb)
outputs['tok_embeddings'] = qtok.reshape(-1)
scales['tok_embeddings'] = stok

# output.weight -> [32000, 288] ; we store transposed as DIM x VOCAB
print('Converting output.weight (transpose)')
outw = model['output.weight']
outw_t = outw.t().contiguous()  # [288, 32000]
qoutw, sout = qint8(outw_t)
outputs['output_weight'] = qoutw.reshape(-1)
scales['output_weight'] = sout

# layers
for L in range(6):
    base = f'layers.{L}.'.encode()
    print(f'Layer {L}: Wq/wk/wv/wo/w1/w2/w3 and norms')
    Wq = model[f'layers.{L}.attention.wq.weight']
    qWq, sWq = qint8(Wq)
    outputs[f'layer{L}_Wq'] = qWq.reshape(-1)
    scales[f'layer{L}_Wq'] = sWq

    Wk = model[f'layers.{L}.attention.wk.weight']
    qWk, sWk = qint8(Wk)
    outputs[f'layer{L}_Wk'] = qWk.reshape(-1)
    scales[f'layer{L}_Wk'] = sWk

    Wv = model[f'layers.{L}.attention.wv.weight']
    qWv, sWv = qint8(Wv)
    outputs[f'layer{L}_Wv'] = qWv.reshape(-1)
    scales[f'layer{L}_Wv'] = sWv

    Wo = model[f'layers.{L}.attention.wo.weight']
    qWo, sWo = qint8(Wo)
    outputs[f'layer{L}_Wo'] = qWo.reshape(-1)
    scales[f'layer{L}_Wo'] = sWo

    W1 = model[f'layers.{L}.feed_forward.w1.weight']
    qW1, sW1 = qint8(W1)
    outputs[f'layer{L}_W1'] = qW1.reshape(-1)
    scales[f'layer{L}_W1'] = sW1

    W2 = model[f'layers.{L}.feed_forward.w2.weight']
    qW2, sW2 = qint8(W2)
    outputs[f'layer{L}_W2'] = qW2.reshape(-1)
    scales[f'layer{L}_W2'] = sW2

    W3 = model[f'layers.{L}.feed_forward.w3.weight']
    qW3, sW3 = qint8(W3)
    outputs[f'layer{L}_W3'] = qW3.reshape(-1)
    scales[f'layer{L}_W3'] = sW3

    # norms (float)
    a_norm = model[f'layers.{L}.attention_norm.weight'].cpu().numpy().astype(np.float32)
    ffn_norm = model[f'layers.{L}.ffn_norm.weight'].cpu().numpy().astype(np.float32)
    outputs[f'layer{L}_attnorm'] = a_norm
    outputs[f'layer{L}_ffnnorm'] = ffn_norm

# final norm
norm_w = model['norm.weight'].cpu().numpy().astype(np.float32)
outputs['norm_weight'] = norm_w

# write C
print('Writing', OUT_C)
with open(OUT_C, 'w') as f:
    f.write('#include <stdint.h>\n')
    f.write('#include "weights_data.h"\n\n')
    # tok embeddings
    write_array(f, 'tok_embeddings_int8', outputs['tok_embeddings'])
    f.write(f'const float scale_tok_embeddings = {scales["tok_embeddings"]:.9e};\n\n')

    # output weight
    write_array(f, 'output_weight_int8', outputs['output_weight'])
    f.write(f'const float scale_output_weight = {scales["output_weight"]:.9e};\n\n')

    # layers
    for L in range(6):
        write_array(f, f'layer{L}_Wq_int8', outputs[f'layer{L}_Wq'])
        f.write(f'const float scale_layer{L}_Wq = {scales[f"layer{L}_Wq"]:.9e};\n\n')
        write_array(f, f'layer{L}_Wk_int8', outputs[f'layer{L}_Wk'])
        f.write(f'const float scale_layer{L}_Wk = {scales[f"layer{L}_Wk"]:.9e};\n\n')
        write_array(f, f'layer{L}_Wv_int8', outputs[f'layer{L}_Wv'])
        f.write(f'const float scale_layer{L}_Wv = {scales[f"layer{L}_Wv"]:.9e};\n\n')
        write_array(f, f'layer{L}_Wo_int8', outputs[f'layer{L}_Wo'])
        f.write(f'const float scale_layer{L}_Wo = {scales[f"layer{L}_Wo"]:.9e};\n\n')

        write_array(f, f'layer{L}_W1_int8', outputs[f'layer{L}_W1'])
        f.write(f'const float scale_layer{L}_W1 = {scales[f"layer{L}_W1"]:.9e};\n\n')
        write_array(f, f'layer{L}_W2_int8', outputs[f'layer{L}_W2'])
        f.write(f'const float scale_layer{L}_W2 = {scales[f"layer{L}_W2"]:.9e};\n\n')
        write_array(f, f'layer{L}_W3_int8', outputs[f'layer{L}_W3'])
        f.write(f'const float scale_layer{L}_W3 = {scales[f"layer{L}_W3"]:.9e};\n\n')

        # float norms
        write_float_array(f, f'layer{L}_attnorm_f', outputs[f'layer{L}_attnorm'])
        write_float_array(f, f'layer{L}_ffnnorm_f', outputs[f'layer{L}_ffnnorm'])

    write_float_array(f, 'norm_weight_f', outputs['norm_weight'])

print('Writing', OUT_H)
with open(OUT_H, 'w') as h:
    h.write('#pragma once\n')
    h.write('#include <stdint.h>\n')
    h.write('#define DIM 288\n')
    h.write('#define VOCAB 32000\n')
    h.write('#define FFN_DIM 768\n\n')
    h.write('extern const int8_t tok_embeddings_int8[];\n')
    h.write('extern const float scale_tok_embeddings;\n')
    h.write('extern const int8_t output_weight_int8[];\n')
    h.write('extern const float scale_output_weight;\n')
    for L in range(6):
        h.write(f'extern const int8_t layer{L}_Wq_int8[];\n')
        h.write(f'extern const float scale_layer{L}_Wq;\n')
        h.write(f'extern const int8_t layer{L}_Wk_int8[];\n')
        h.write(f'extern const float scale_layer{L}_Wk;\n')
        h.write(f'extern const int8_t layer{L}_Wv_int8[];\n')
        h.write(f'extern const float scale_layer{L}_Wv;\n')
        h.write(f'extern const int8_t layer{L}_Wo_int8[];\n')
        h.write(f'extern const float scale_layer{L}_Wo;\n')
        h.write(f'extern const int8_t layer{L}_W1_int8[];\n')
        h.write(f'extern const float scale_layer{L}_W1;\n')
        h.write(f'extern const int8_t layer{L}_W2_int8[];\n')
        h.write(f'extern const float scale_layer{L}_W2;\n')
        h.write(f'extern const int8_t layer{L}_W3_int8[];\n')
        h.write(f'extern const float scale_layer{L}_W3;\n')
        h.write(f'extern const float layer{L}_attnorm_f[];\n')
        h.write(f'extern const float layer{L}_ffnnorm_f[];\n')
    h.write('extern const float norm_weight_f[];\n')

print('Done')
