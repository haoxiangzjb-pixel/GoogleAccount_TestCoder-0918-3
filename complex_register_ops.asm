; Complex x86 Assembly program demonstrating register operations
section .data
    result_msg db 'Sum result: ', 0
    newline db 10, 0  ; Newline character

section .bss
    result resd 1     ; Reserve space for result

section .text
    global _start

_start:
    ; Initialize multiple registers with different values
    mov eax, 100      ; First number
    mov ebx, 50       ; Second number  
    mov ecx, 25       ; Third number
    mov edx, 15       ; Fourth number
    mov esi, 10       ; Fifth number
    mov edi, 5        ; Sixth number
    
    ; Perform multiple addition operations
    add eax, ebx      ; eax = 100 + 50 = 150
    add eax, ecx      ; eax = 150 + 25 = 175
    add eax, edx      ; eax = 175 + 15 = 190
    add eax, esi      ; eax = 190 + 10 = 200
    add eax, edi      ; eax = 200 + 5 = 205
    
    ; Store final result in memory
    mov [result], eax
    
    ; Exit the program properly
    mov eax, 1        ; sys_exit
    xor ebx, ebx      ; Clear ebx (set to 0) using XOR
    int 0x80