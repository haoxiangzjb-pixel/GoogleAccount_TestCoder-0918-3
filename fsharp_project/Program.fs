open System

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x) // Возведение в квадрат
    |> List.filter (fun x -> x > 10) // Оставить только те, что больше 10

[<EntryPoint>]
let main argv =
    let originalList = [1; 2; 3; 4; 5; 6]
    let processedList = processNumbers originalList

    printfn "Original list: %A" originalList
    printfn "Processed list (squared and filtered > 10): %A" processedList

    // Генерация случайного имени файла
    let random = Random()
    let fileName = sprintf "output_%d.txt" (random.Next(1000, 9999))

    // Сохранение результата в файл
    File.WriteAllText(fileName, (sprintf "%A" processedList))
    printfn "Result saved to %s" fileName

    0 // Возврат кода выхода