#!/usr/bin/env bash
# Assemble one bare-metal test: build_asm.sh asm/foo.S  ->  build/foo.{elf,hex,lst}
# LD=link_soc.ld selects the linker script of the full SoC (4 KB instruction SRAM).
set -e
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$HERE/../tools/env.sh" 2>/dev/null || true
SRC="$1"; NAME="$(basename "${SRC%.S}")"; OUT="$HERE/build"; mkdir -p "$OUT"
riscv32-unknown-elf-gcc -march=rv32i -mabi=ilp32 -nostdlib -nostartfiles \
    -Wl,-T,"$HERE/${LD:-link_test.ld}" -I"$HERE/asm" -o "$OUT/$NAME.elf" "$SRC"
riscv32-unknown-elf-objcopy -O binary -j .text -j .data "$OUT/$NAME.elf" "$OUT/$NAME.bin"
"${PYTHON:-python3}" "$HERE/mkhex.py" "$OUT/$NAME.bin" "$OUT/$NAME.hex"
riscv32-unknown-elf-objdump -d -M no-aliases "$OUT/$NAME.elf" > "$OUT/$NAME.lst"
