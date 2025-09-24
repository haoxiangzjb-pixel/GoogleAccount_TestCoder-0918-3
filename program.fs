open System
open System.IO

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x) // Возведение в квадрат
    |> List.filter (fun x -> x > 10) // Оставить только те, что больше 10

let numbers = [1; 2; 3; 4; 5; 6]
let processedNumbers = processNumbers numbers

let fileName = Path.GetRandomFileName() + ".txt"
File.WriteAllLines(fileName, [| "Original: " + String.concat ", " (numbers |> List.map string)
                                 "Processed: " + String.concat ", " (processedNumbers |> List.map string) |])

printfn "Результаты записаны в файл: %s" fileName