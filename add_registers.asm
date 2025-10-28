section .data
    result_msg db 'The sum is: ', 0
    result dd 0

section .text
    global _start

_start:
    ; Load values into registers
    mov eax, 10      ; First number in EAX
    mov ebx, 20      ; Second number in EBX
    
    ; Add the values
    add eax, ebx     ; EAX = EAX + EBX
    
    ; Store result
    mov [result], eax
    
    ; Exit program
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80