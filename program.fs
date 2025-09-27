open System
open System.IO

// Функция для обработки списка чисел: находит сумму, количество и среднее
let processNumbers numbers =
    match numbers with
    | [] -> 0, 0, 0.0
    | _ ->
        let sum = List.sum numbers
        let count = List.length numbers
        let average = (float sum) / (float count)
        sum, count, average

// Пример списка чисел
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Обработка списка
let sum, count, avg = processNumbers numbers

// Формирование строки результата
let result = sprintf "Список: %A\nСумма: %d\nКоличество: %d\nСреднее: %.2f\n" numbers sum count avg

// Генерация случайного имени файла
let random = Random()
let fileName = sprintf "/workspace/output_%d.txt" random.Next

// Сохранение результата в файл
File.WriteAllText(fileName, result)

printfn "Результаты обработки сохранены в файл: %s" fileName
printfn "%s" result
