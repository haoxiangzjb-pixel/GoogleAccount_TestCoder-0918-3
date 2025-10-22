// Простая программа F# для обработки списка чисел
open System

// Определение списка чисел
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Функция для вычисления суммы
let sum = List.sum numbers

// Функция для вычисления среднего значения
let average = List.average (List.map float numbers)

// Функция для фильтрации четных чисел
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers

// Вывод результатов
printfn "Исходный список: %A" numbers
printfn "Сумма: %d" sum
printfn "Среднее значение: %.2f" average
printfn "Четные числа: %A" evenNumbers

// Дополнительная обработка - возведение в квадрат
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Числа в квадрате: %A" squaredNumbers