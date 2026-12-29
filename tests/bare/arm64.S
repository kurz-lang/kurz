// The first instructions: a stack, decimal numbers, then the program, and then the emulator stops
.section .text.first, "ax"
.globl _start
_start:
    adrp x0, stack_top
    add x0, x0, :lo12:stack_top
    mov sp, x0
    mov x0, #(3 << 20)
    msr cpacr_el1, x0
    isb
    bl start
    ldr x1, =finished
    mov x0, #0x18
    hlt #0xf000
.balign 8
finished: .quad 0x20026, 0
