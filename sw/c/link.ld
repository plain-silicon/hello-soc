/* link.ld -- where the pieces of a C program live.
 *
 * Code goes in the instruction SRAM. Constants (.rodata), initialised variables
 * (.data) and zeroed variables (.bss) go in the data SRAM, because the core can
 * only load from the data side. The stack grows down from the top of the data
 * SRAM; the last 16 bytes are left for the verdict word. */
MEMORY
{
    IMEM (rx)  : ORIGIN = 0x00000000, LENGTH = 4K
    DMEM (rw)  : ORIGIN = 0x00010000, LENGTH = 4K - 16
}
ENTRY(_start)
SECTIONS
{
    .text : { *(.text.start) *(.text*) } > IMEM

    .rodata : { *(.rodata*) *(.srodata*) . = ALIGN(4); } > DMEM
    .data   : { *(.data*) *(.sdata*)     . = ALIGN(4); } > DMEM
    .bss    : { _bss_start = .; *(.bss*) *(.sbss*) *(COMMON) . = ALIGN(4); _bss_end = .; } > DMEM

    _stack_top = ORIGIN(DMEM) + LENGTH(DMEM);
    /DISCARD/ : { *(.comment) *(.riscv.attributes) *(.eh_frame*) }
}
