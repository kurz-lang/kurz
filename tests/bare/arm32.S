// The first instructions: the program, and then the emulator stops
.syntax unified
.thumb
.section .text.first, "ax"
.globl first
.type first, %function
.thumb_func
first:
    bl start
    ldr r1, =0x20026
    movs r0, #0x18
    bkpt #0xab
    b .
.ltorg
