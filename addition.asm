section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, 5      ; 将5加载到EAX寄存器
    mov ebx, 10     ; 将10加载到EBX寄存器

    ; 计算和
    add eax, ebx    ; EAX = EAX + EBX

    ; 将结果保存到内存位置（可选）
    mov [result], eax

    ; 退出程序
    mov eax, 1      ; sys_exit系统调用号
    xor ebx, ebx    ; 退出状态码
    int 0x80        ; 调用内核

section .data
    result dd 0     ; 用于保存结果的内存位置