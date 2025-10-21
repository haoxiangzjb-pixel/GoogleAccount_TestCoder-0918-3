; x86汇编程序 - 使用寄存器计算和
; 将几个数字相加并保存结果到内存

section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    sum resb 4          ; 用于存储结果的内存位置

section .text
    global _start

_start:
    ; 初始化寄存器，计算几个数字的和
    mov eax, 10         ; 将10放入eax
    mov ebx, 20         ; 将20放入ebx
    add eax, ebx        ; eax = eax + ebx = 10 + 20 = 30
    
    mov ebx, 30         ; 将30放入ebx
    add eax, ebx        ; eax = eax + ebx = 30 + 30 = 60
    
    mov ebx, 40         ; 将40放入ebx
    add eax, ebx        ; eax = eax + ebx = 60 + 40 = 100
    
    ; 将最终结果保存到内存中的sum位置
    mov [sum], eax
    
    ; 退出程序
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核