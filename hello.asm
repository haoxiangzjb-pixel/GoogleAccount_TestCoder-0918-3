section .data
    hello db 'Hello', 0

section .text
    global _start

_start:
    ; write syscall
    mov eax, 4          ; syscall number for sys_write
    mov ebx, 1          ; file descriptor 1 (stdout)
    mov ecx, hello      ; message to write
    mov edx, 5          ; number of bytes to write
    int 0x80            ; call kernel

    ; exit syscall
    mov eax, 1          ; syscall number for sys_exit
    xor ebx, ebx        ; exit status 0
    int 0x80            ; call kernel