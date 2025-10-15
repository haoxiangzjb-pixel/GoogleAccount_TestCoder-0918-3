open System

// Пример обработки списка чисел: вычисление квадратов четных чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x % 2 = 0) // Фильтруем четные числа
    |> List.map (fun x -> x * x)        // Вычисляем квадраты

[<EntryPoint>]
let main argv =
    let originalList = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    let processedList = processNumbers originalList

    printfn "Original list: %A" originalList
    printfn "Processed list (squares of even numbers): %A" processedList

    0