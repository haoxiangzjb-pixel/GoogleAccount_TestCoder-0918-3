// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0) // Фильтруем положительные числа
    |> List.map (fun x -> x * x)     // Возводим в квадрат
    |> List.sort                     // Сортируем по возрастанию

// Пример списка чисел
let originalList = [ -2; 4; -1; 3; 0; 5; -3; 2 ]

// Обрабатываем список
let processedList = processNumbers originalList

// Выводим результаты
printfn "Original list: %A" originalList
printfn "Processed list (positive, squared, sorted): %A" processedList

// Сохраняем результат в файл со случайным именем
open System
open System.IO

let randomFileName = Path.GetRandomFileName() + ".txt"
let outputContent = sprintf "Original: %A\nProcessed: %A" originalList processedList
File.WriteAllText(randomFileName, outputContent)
printfn "Results saved to %s" randomFileName