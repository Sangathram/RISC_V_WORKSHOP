.section .text.start
.global _start
_start:
    li sp, 0x3f0
    call main
loop:
    j loop
