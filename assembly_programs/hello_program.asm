section .data
    hello_msg db 'Hello', 0xA
    hello_len equ $ - hello_msg

section .text
    global _start

_start:
    ; write system call
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, hello_msg  ; message
    mov rdx, hello_len  ; length
    syscall

    ; exit system call
    mov rax, 60         ; sys_exit
    mov rdi, 0          ; status
    syscall