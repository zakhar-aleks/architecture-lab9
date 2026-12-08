section .data
    number dq 100

section .text
    global _start
    global address_ready

_start:
    mov rax, 10
    mov r8, rax
    lea rbx, [rel number]
    mov r9, [rbx]
    lea r10, [rbx + 8]

address_ready:
    mov eax, 60
    xor edi, edi
    syscall
