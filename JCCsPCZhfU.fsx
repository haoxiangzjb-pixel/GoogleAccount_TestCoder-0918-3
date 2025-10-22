// Программа F# для расширенной обработки списка чисел
open System

// Определение списка чисел
let numbers = [5; 8; 3; 9; 1; 7; 4; 6; 2; 10]

// Функция для вычисления суммы
let sum = List.sum numbers

// Функция для вычисления среднего значения
let average = List.average (List.map float numbers)

// Функция для фильтрации четных чисел
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers

// Функция для фильтрации нечетных чисел
let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers

// Функция для нахождения максимального и минимального значений
let max = List.max numbers
let min = List.min numbers

// Вывод результатов
printfn "Исходный список: %A" numbers
printfn "Сумма: %d" sum
printfn "Среднее значение: %.2f" average
printfn "Максимальное значение: %d" max
printfn "Минимальное значение: %d" min
printfn "Четные числа: %A" evenNumbers
printfn "Нечетные числа: %A" oddNumbers

// Дополнительная обработка - возведение в квадрат
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Числа в квадрате: %A" squaredNumbers

// Сортировка списка
let sortedNumbers = List.sort numbers
printfn "Отсортированный список: %A" sortedNumbers