; x86 Assembly program to calculate sum using registers
section .data
    msg db 'Calculation completed', 0xA, 0
    msg_len equ $ - msg

section .bss

section .text
    global _start

_start:
    ; Load initial values into different registers
    mov eax, 15      ; First operand
    mov ebx, 25      ; Second operand
    mov ecx, 30      ; Third operand
    mov edx, 10      ; Fourth operand
    
    ; Perform addition using different registers
    add eax, ebx     ; EAX = EAX + EBX (15 + 25 = 40)
    add eax, ecx     ; EAX = EAX + ECX (40 + 30 = 70)
    add eax, edx     ; EAX = EAX + EDX (70 + 10 = 80)
    
    ; Result is now in EAX register (80)
    
    ; Print message (optional - for demonstration)
    mov edx, msg_len ; Message length
    mov ecx, msg     ; Message to write
    mov ebx, 1       ; File descriptor (stdout)
    mov eax, 4       ; System call number (sys_write)
    int 0x80         ; Call kernel
    
    ; Exit program
    mov eax, 1       ; System call number (sys_exit)
    mov ebx, 0       ; Exit status
    int 0x80         ; Call kernel