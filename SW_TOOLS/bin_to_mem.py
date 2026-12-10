#!/usr/bin/env python3
"""
SW_TOOLS/bin_to_mem.py
OWAS eFPGA Subsystem — Bitstream Format Converter

Converts a raw FABulous bitstream binary (.bin, 39,316 bytes / 9,829 32-bit
words) into simulation or firmware-friendly formats:
  - hex  : byte-per-line lowercase hex (for $readmemh / scripts/run_fabric_sim.py)
  - mem  : 32-bit little-endian word-per-line hex (for CPU CONFIG_DATA bursts)
  - c    : C header exporting `static const uint32_t <symbol>[9829]`
"""

import argparse
from pathlib import Path

EXPECTED_BITSTREAM_BYTES = 39316


def convert_bin_to_hex(data: bytes, out_path: Path, pad_to: int) -> None:
    total = max(len(data), pad_to)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        for i in range(total):
            f.write(f"{data[i]:02x}\n" if i < len(data) else "00\n")


def convert_bin_to_word_mem(data: bytes, out_path: Path) -> None:
    padded = data + bytes((-len(data)) % 4)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        for off in range(0, len(padded), 4):
            word = int.from_bytes(padded[off : off + 4], "little")
            f.write(f"{word:08x}\n")


def convert_bin_to_c_header(data: bytes, out_path: Path, symbol: str) -> None:
    padded = data + bytes((-len(data)) % 4)
    words = [int.from_bytes(padded[i : i + 4], "little") for i in range(0, len(padded), 4)]
    guard = f"{symbol.upper()}_H"
    out_path.parent.mkdir(parents=True, exist_ok=True)
    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(f"#ifndef {guard}\n#define {guard}\n\n")
        f.write("#include <stdint.h>\n\n")
        f.write(f"#define {symbol.upper()}_BYTES {len(data)}U\n")
        f.write(f"#define {symbol.upper()}_WORDS {len(words)}U\n\n")
        f.write(f"static const uint32_t {symbol}[{len(words)}] = {{\n")
        for i in range(0, len(words), 8):
            chunk = ", ".join(f"0x{w:08X}U" for w in words[i : i + 8])
            comma = "," if (i + 8) < len(words) else ""
            f.write(f"    {chunk}{comma}\n")
        f.write("};\n\n")
        f.write(f"#endif /* {guard} */\n")


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Convert a raw OWAS FABulous .bin bitstream to .hex, 32-bit .mem, or C header."
    )
    parser.add_argument("input_bin", type=Path, help="Input raw .bin bitstream (e.g. SOFT_LOGIC/flex/flex.bin)")
    parser.add_argument("-o", "--output", type=Path, required=True, help="Output file path")
    parser.add_argument(
        "-f",
        "--format",
        choices=("hex", "mem", "c"),
        default="hex",
        help="Output format: 'hex' (byte-per-line), 'mem' (32-bit LE word-per-line), or 'c' (C header).",
    )
    parser.add_argument("--symbol", default="efpga_bitstream_words", help="C symbol name (for --format c)")
    parser.add_argument(
        "--pad-bytes",
        type=int,
        default=EXPECTED_BITSTREAM_BYTES,
        help=f"Pad byte-hex output to this many bytes (default: {EXPECTED_BITSTREAM_BYTES}).",
    )
    args = parser.parse_args()

    data = args.input_bin.read_bytes()
    if len(data) != EXPECTED_BITSTREAM_BYTES:
        print(
            f"[WARN] Bitstream size is {len(data)} bytes (expected {EXPECTED_BITSTREAM_BYTES} bytes for OWAS 9x16 fabric)."
        )

    if args.format == "hex":
        convert_bin_to_hex(data, args.output, args.pad_bytes)
    elif args.format == "mem":
        convert_bin_to_word_mem(data, args.output)
    else:
        convert_bin_to_c_header(data, args.output, args.symbol)

    print(f"[OK] Wrote {args.output} ({args.format}, {len(data)} source bytes)")


if __name__ == "__main__":
    main()
