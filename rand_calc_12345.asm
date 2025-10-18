; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段（可选，我们主要使用寄存器）

section .text
    global _start

_start:
    ; 将要相加的数值加载到寄存器中
    mov eax, 5       ; 第一个数存入EAX寄存器
    mov ebx, 15      ; 第二个数存入EBX寄存器
    mov ecx, 25      ; 第三个数存入ECX寄存器
    mov edx, 35      ; 第四个数存入EDX寄存器
    
    ; 执行加法运算
    add eax, ebx     ; EAX = EAX + EBX
    add eax, ecx     ; EAX = EAX + ECX
    add eax, edx     ; EAX = EAX + EDX (累加所有值)
    
    ; 此时EAX寄存器包含总和 (5 + 15 + 25 + 35 = 80)
    
    ; 退出程序
    mov eax, 1       ; 系统调用号 (sys_exit)
    int 0x80         ; 调用内核