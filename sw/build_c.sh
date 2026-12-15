#!/usr/bin/env bash
# Build a C program for the SoC:  build_c.sh c/hello.c  ->  build/hello.{elf,imem.hex,dmem.hex,lst,map}
set -e
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$HERE/../tools/env.sh" 2>/dev/null || true
SRC="$1"; NAME="$(basename "${SRC%.c}")"; OUT="$HERE/build"; mkdir -p "$OUT"
riscv32-unknown-elf-gcc -march=rv32i -mabi=ilp32 -O2 -Wall -Wextra -ffreestanding \
    -nostdlib -nostartfiles -I"$HERE/c" -T "$HERE/c/link.ld" \
    -Wl,-Map,"$OUT/$NAME.map" -o "$OUT/$NAME.elf" \
    "$HERE/c/crt0.S" "$SRC" -lgcc
"${PYTHON:-python3}" "$HERE/elf2hex.py" "$OUT/$NAME.elf" "$OUT/$NAME"
riscv32-unknown-elf-objdump -d -M no-aliases "$OUT/$NAME.elf" > "$OUT/$NAME.lst"
riscv32-unknown-elf-size "$OUT/$NAME.elf"
