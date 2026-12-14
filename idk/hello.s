.global _start
.section .text
_start:
mov x0, #01
ldr x1, =hello
mov x2, #8
mov x8, #64
svc #0
mov x8, #93
mov x0, #0
svc #0
.section .data
hello:
.ascii "Hello\n"