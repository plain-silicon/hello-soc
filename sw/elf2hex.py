#!/usr/bin/env python3
"""Split a linked ELF into the two memory images of the SoC.

Reads the program headers of a 32-bit little-endian ELF and writes
  <out>.imem.hex   words for the instruction SRAM (addresses below 0x10000)
  <out>.dmem.hex   words for the data SRAM        (addresses 0x10000 and up)
one 32-bit word per line, ready for $readmemh. Only the words the program
provides are written, so memory beyond them keeps whatever the testbench put there. The simulator's loader plays the
part that boot storage would play in a real system."""
import struct, sys

elf, out = sys.argv[1], sys.argv[2]
d = open(elf, "rb").read()
assert d[:4] == b"\x7fELF" and d[4] == 1 and d[5] == 1, "need a 32-bit little-endian ELF"
e_phoff, = struct.unpack_from("<I", d, 28)
e_phentsize, e_phnum = struct.unpack_from("<HH", d, 42)
imem, dmem = bytearray(4096), bytearray(4096)
used = {"imem": 0, "dmem": 0}              # bytes actually loaded; the rest is left alone
for i in range(e_phnum):
    p_type, p_offset, p_vaddr, p_paddr, p_filesz, p_memsz, p_flags, p_align = \
        struct.unpack_from("<8I", d, e_phoff + i * e_phentsize)
    if p_type != 1 or p_filesz == 0:          # PT_LOAD only
        continue
    seg = d[p_offset:p_offset + p_filesz]
    if p_paddr < 0x10000:
        assert p_paddr + p_filesz <= 4096, "program does not fit the instruction SRAM"
        imem[p_paddr:p_paddr + p_filesz] = seg
        used["imem"] = max(used["imem"], p_paddr + p_filesz)
    else:
        off = p_paddr - 0x10000
        assert off + p_filesz <= 4096, "data does not fit the data SRAM"
        dmem[off:off + p_filesz] = seg
        used["dmem"] = max(used["dmem"], off + p_filesz)
for name, mem, n in ((".imem.hex", imem, used["imem"]), (".dmem.hex", dmem, used["dmem"])):
    with open(out + name, "w") as f:
        for i in range(0, (n + 3) // 4 * 4, 4):          # only the words the program provides
            f.write("%08x\n" % int.from_bytes(mem[i:i + 4], "little"))
