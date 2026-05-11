; Функция сложения двух чисел на x86 ассемблере (синтаксис NASM)
; Входные параметры:
;   eax - первое число
;   ebx - второе число
; Возвращаемое значение:
;   eax - сумма (eax + ebx)

section .text
    global add_numbers

add_numbers:
    push ebp
    mov ebp, esp
    
    ; Сохраняем регистр ebx
    push ebx
    
    ; Выполняем сложение: eax = eax + ebx
    add eax, ebx
    
    ; Восстанавливаем регистр ebx
    pop ebx
    
    ; Восстанавливаем указатель кадра стека
    pop ebp
    
    ; Возврат из функции
    ret
