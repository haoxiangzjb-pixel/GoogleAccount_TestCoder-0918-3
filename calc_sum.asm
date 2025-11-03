section .data
    value1  dd  15          ; 第一个值
    value2  dd  25          ; 第二个值
    sum     dd  0           ; 存储和

section .text
    global _start

_start:
    ; 将数值加载到寄存器
    mov ecx, [value1]       ; 将value1加载到ECX寄存器
    mov edx, [value2]       ; 将value2加载到EDX寄存器
    
    ; 使用不同的寄存器进行加法运算
    mov eax, ecx            ; 将ECX的值复制到EAX
    add eax, edx            ; EAX = EAX + EDX (即 value1 + value2)
    
    ; 将结果存储到内存位置
    mov [sum], eax          ; 保存计算结果
    
    ; 程序正常退出
    mov eax, 1              ; 系统调用号 (sys_exit)
    xor ebx, ebx            ; 退出状态码为0
    int 0x80                ; 调用内核