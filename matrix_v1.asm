section .data
    matrix dd 11, 12, 13, 14
           dd 21, 22, 23, 24
           dd 31, 32, 33, 34
           dd 41, 42, 43, 44

section .text
    global _start
    global matrix_ready

_start:
    lea rbx, [rel matrix]
    mov r8, 0
    mov r9, 0
    lea rax, [r9 + r8*4]
    mov r10d, [rbx + rax*4]
    mov dword [rbx + rax*4], 101
    mov r11d, [rbx + rax*4]

matrix_ready:
    mov eax, 60
    xor edi, edi
    syscall
