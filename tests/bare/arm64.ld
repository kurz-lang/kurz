ENTRY(_start)
SECTIONS
{
    . = 0x40080000;
    .text : { *(.text.first) *(.text .text.*) }
    .vectors : ALIGN(2048) { table_start = .; KEEP(*(.vectors)) }
    .rodata : { *(.rodata .rodata.*) }
    .data : { *(.data .data.*) }
    .bss : { *(.bss .bss.*) *(COMMON) }
    . = ALIGN(16);
    . = . + 0x10000;
    stack_top = .;
}
