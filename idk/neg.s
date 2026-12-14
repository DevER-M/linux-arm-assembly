.global _start
.section .text

_start:
mov x4,#-10
add x0,x4,#2000
ldr x1,=buf
str x0,[x1]
mov x0,#1
mov x2,#1
mov x8,#64

svc #0

.data
buf:
.space 16