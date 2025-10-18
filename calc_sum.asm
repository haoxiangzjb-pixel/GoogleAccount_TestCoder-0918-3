; x86汇编程序：使用寄存器计算和
section .data
    result_msg db 'Sum is: ', 0
    newline db 10, 0

section .bss
    result resb 4

section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 10      ; 第一个数
    mov ebx, 20      ; 第二个数
    mov ecx, 5       ; 第三个数
    mov edx, 15      ; 第四个数

    ; 计算和 (eax = eax + ebx + ecx + edx)
    add eax, ebx     ; eax = eax + ebx (10 + 20 = 30)
    add eax, ecx     ; eax = eax + ecx (30 + 5 = 35)
    add eax, edx     ; eax = eax + edx (35 + 15 = 50)

    ; 将结果存储到内存
    mov [result], eax

    ; 将结果转换为字符串并打印（简化版本，仅演示寄存器操作）
    ; 实际的打印部分会比较复杂，这里主要演示寄存器计算

    ; 程序退出
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80