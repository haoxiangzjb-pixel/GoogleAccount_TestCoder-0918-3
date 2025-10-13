section .text
    global _start

_start:
    ; Сложение двух чисел: 5 и 3
    mov eax, 5      ; Загрузить первое число в регистр eax
    mov ebx, 3      ; Загрузить второе число в регистр ebx
    add eax, ebx    ; Сложить числа, результат в eax

    ; Выход из программы
    mov ebx, 0      ; Код возврата 0
    mov eax, 1      ; Системный вызов sys_exit
    int 0x80        ; Вызов ядра