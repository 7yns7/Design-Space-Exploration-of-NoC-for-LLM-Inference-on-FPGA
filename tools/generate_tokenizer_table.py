#!/usr/bin/env python3
"""
Generate a C token table from tokenizer.bin in llama2.c format:
  int32 max_token_length
  repeated:
    float score
    int32 token_len
    token bytes[token_len]

Outputs:
  - dse/sw/tinyllm_app/src/tokenizer_table.h
  - dse/sw/tinyllm_app/src/tokenizer_table.c

All token bytes are emitted as octal escapes to avoid invalid C literals
with control characters, quotes, backslashes, or non-ASCII bytes.
"""

from __future__ import annotations

import argparse
import struct
from pathlib import Path


def parse_tokenizer_bin(path: Path):
    data = path.read_bytes()
    off = 0
    if len(data) < 4:
        raise ValueError(f"{path} is too small")

    max_token_length = struct.unpack_from("<i", data, off)[0]
    off += 4

    tokens: list[bytes] = []
    while off + 8 <= len(data):
        _score = struct.unpack_from("<f", data, off)[0]
        off += 4
        tok_len = struct.unpack_from("<i", data, off)[0]
        off += 4

        if tok_len < 0:
            raise ValueError(f"Negative token length at index {len(tokens)}")
        if off + tok_len > len(data):
            raise ValueError(f"Truncated token at index {len(tokens)}")

        tokens.append(data[off : off + tok_len])
        off += tok_len

    if off != len(data):
        raise ValueError(f"Trailing bytes after parse: {len(data) - off}")

    return max_token_length, tokens


def c_octal_escape_bytes(raw: bytes) -> str:
    # Fixed-width octal escapes are unambiguous in C and ASCII-safe.
    return "".join(f"\\{b:03o}" for b in raw)


def write_header(path: Path):
    content = (
        "#pragma once\n"
        "#include <stdint.h>\n\n"
        "extern const char *token_table[];\n"
        "extern const unsigned token_table_size;\n"
    )
    path.write_text(content, encoding="ascii", newline="\n")


def write_source(path: Path, tokens: list[bytes]):
    with path.open("w", encoding="ascii", newline="\n") as f:
        f.write('#include "tokenizer_table.h"\n\n')
        f.write("const char *token_table[] = {\n")
        for tok in tokens:
            esc = c_octal_escape_bytes(tok)
            f.write(f'    "{esc}",\n')
        f.write("};\n\n")
        f.write(f"const unsigned token_table_size = {len(tokens)};\n")


def main():
    parser = argparse.ArgumentParser(description="Generate tokenizer_table.c/h from tokenizer.bin")
    parser.add_argument(
        "--tokenizer-bin",
        default=str(Path(__file__).resolve().parents[1] / "tokenizer.bin"),
        help="Path to tokenizer.bin",
    )
    parser.add_argument(
        "--out-dir",
        default=str(Path(__file__).resolve().parents[1] / "dse" / "sw" / "tinyllm_app" / "src"),
        help="Output directory for tokenizer_table.c/h",
    )
    args = parser.parse_args()

    tokenizer_bin = Path(args.tokenizer_bin).resolve()
    out_dir = Path(args.out_dir).resolve()
    out_dir.mkdir(parents=True, exist_ok=True)

    h_path = out_dir / "tokenizer_table.h"
    c_path = out_dir / "tokenizer_table.c"

    max_tok_len, tokens = parse_tokenizer_bin(tokenizer_bin)
    write_header(h_path)
    write_source(c_path, tokens)

    print(f"[OK] Parsed tokenizer.bin: {tokenizer_bin}")
    print(f"[OK] max_token_length={max_tok_len}, vocab={len(tokens)}")
    print(f"[OK] Wrote: {h_path}")
    print(f"[OK] Wrote: {c_path}")


if __name__ == "__main__":
    main()

