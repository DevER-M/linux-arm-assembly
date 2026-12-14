.global _start
.section .text

fn:
mov x8,#93
mov x0,#12
svc #0
ret

_start:
bl fn