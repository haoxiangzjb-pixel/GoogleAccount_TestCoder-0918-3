open System

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0) // Фильтруем положительные числа
    |> List.map (fun x -> x * x)     // Возводим в квадрат
    |> List.rev                      // Разворачиваем список

[<EntryPoint>]
let main argv =
    let inputList = [1; -2; 3; 4; -5; 6; 7]
    let processed = processNumbers inputList
    printfn "Original list: %A" inputList
    printfn "Processed list: %A" processed

    // Сохраняем результат в файл со случайным именем
    let fileName = sprintf "output_%d.txt" (DateTime.Now.Ticks % 1000000L)
    use file = new System.IO.StreamWriter(fileName)
    file.WriteLine(sprintf "Original list: %A" inputList)
    file.WriteLine(sprintf "Processed list: %A" processed)
    printfn "Result saved to %s" fileName
    0