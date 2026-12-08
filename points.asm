struc Point
    .x: resd 1
    .y: resd 1
endstruc

section .data
    points dd 10, 20
           dd 11, 21
           dd 12, 22

section .text
    global _start
    global points_ready

_start:
    lea rbx, [rel points]
    mov rcx, 1
    mov r8d, [rbx + rcx*Point_size + Point.x]
    mov r9d, [rbx + rcx*Point_size + Point.y]
    mov dword [rbx + rcx*Point_size + Point.y], 99
    mov r10d, [rbx + rcx*Point_size + Point.y]

points_ready:
    mov eax, 60
    xor edi, edi
    syscall
