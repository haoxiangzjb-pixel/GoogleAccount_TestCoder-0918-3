open System

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0)  // Оставить только положительные
    |> List.map (fun x -> x * x)     // Возвести в квадрат
    |> List.sortDescending         // Отсортировать по убыванию

[<EntryPoint>]
let main argv =
    let inputNumbers = [1; -2; 3; 4; -5; 6; 7; -8; 9]
    let processedNumbers = processNumbers inputNumbers
    printfn "Input: %A" inputNumbers
    printfn "Output: %A" processedNumbers
    0