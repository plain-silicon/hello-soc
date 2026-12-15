/* Linker script for programs that run on the full SoC (memory map of soc_top). */
MEMORY
{
    IMEM (rx)  : ORIGIN = 0x00000000, LENGTH = 4K
    DMEM (rw)  : ORIGIN = 0x00010000, LENGTH = 4K
}
SECTIONS
{
    .text : { *(.text.start) *(.text*) } > IMEM
    .data : { *(.data*) *(.sdata*) }     > DMEM
    .bss  : { *(.bss*) *(COMMON) }       > DMEM
    /DISCARD/ : { *(.comment) *(.riscv.attributes) }
}
