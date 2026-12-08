section .data
    numbers dd 10, 20, 30, 40, 50

section .text
    global _start
    global array_ready

_start:
    lea rbx, [rel numbers]
    mov ecx, 3
    mov eax, [rbx + rcx*4]
    mov r8d, eax
    mov dword [rbx + rcx*4], 99
    mov r9d, [rbx + rcx*4]

array_ready:
    mov eax, 60
    xor edi, edi
    syscall
