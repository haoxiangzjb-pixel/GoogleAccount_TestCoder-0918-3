section .data
    hello_msg db 'Hello', 0xA, 0xD
    hello_len equ $ - hello_msg

section .text
    global _start

_start:
    ; Write the message to stdout
    mov eax, 4          ; sys_write system call
    mov ebx, 1          ; stdout file descriptor
    mov ecx, hello_msg  ; message to write
    mov edx, hello_len  ; message length
    int 0x80            ; call kernel

    ; Exit the program
    mov eax, 1          ; sys_exit system call
    mov ebx, 0          ; exit status
    int 0x80            ; call kernel