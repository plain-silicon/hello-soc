/* Linker script for the bare core tests (no bus, no peripherals).
   The test instruction memory is 32 KB so long self-checking programs fit. */
MEMORY
{
    IMEM (rx)  : ORIGIN = 0x00000000, LENGTH = 32K
    DMEM (rw)  : ORIGIN = 0x00010000, LENGTH = 4K
}
SECTIONS
{
    .text : { *(.text.start) *(.text*) } > IMEM
    .data : { *(.data*) *(.sdata*) }     > DMEM
    .bss  : { *(.bss*) *(COMMON) }       > DMEM
    /DISCARD/ : { *(.comment) *(.riscv.attributes) }
}
