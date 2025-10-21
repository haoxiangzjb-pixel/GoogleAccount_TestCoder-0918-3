; x86 Assembly program to calculate sum of two registers
; This program calculates the sum of values in EAX and EBX registers
; and stores the result in ECX register

section .data
    ; Data section - not used in this simple example

section .text
    global _start

_start:
    ; Initialize registers with values to add
    mov eax, 15      ; Load 15 into EAX register
    mov ebx, 25      ; Load 25 into EBX register
    
    ; Calculate sum
    add eax, ebx     ; Add EBX to EAX, result stored in EAX
    mov ecx, eax     ; Move the result to ECX register
    
    ; Exit program
    mov eax, 1       ; sys_exit system call number
    int 0x80         ; Call kernel