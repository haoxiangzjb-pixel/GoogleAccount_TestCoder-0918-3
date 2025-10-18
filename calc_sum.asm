; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段（可选，我们主要使用寄存器）

section .text
    global _start

_start:
    ; 将要相加的数值加载到寄存器中
    mov eax, 10      ; 第一个数存入EAX寄存器
    mov ebx, 20      ; 第二个数存入EBX寄存器
    mov ecx, 30      ; 第三个数存入ECX寄存器
    
    ; 执行加法运算
    add eax, ebx     ; EAX = EAX + EBX
    add eax, ecx     ; EAX = EAX + ECX (累加所有值)
    
    ; 此时EAX寄存器包含总和 (10 + 20 + 30 = 60)
    
    ; 将结果保存到内存位置（可选，为了演示）
    ; mov [result], eax
    
    ; 退出程序
    mov eax, 1       ; 系统调用号 (sys_exit)
    int 0x80         ; 调用内核

; 可选：用于存储结果的内存位置
; section .bss
;     result resd 1