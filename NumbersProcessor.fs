open System

// Функция для обработки списка чисел: вычисляет квадраты положительных чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0) // Оставить только положительные
    |> List.map (fun x -> x * x)     // Возвести в квадрат

[<EntryPoint>]
let main argv =
    let originalList = [1; -2; 3; 4; -5; 6; 0; 7]
    let processedList = processNumbers originalList

    printfn "Оригинальный список: %A" originalList
    printfn "Обработанный список (квадраты положительных): %A" processedList

    // Сохранение результата в файл со случайным именем
    let fileName = sprintf "output_%d.txt" (DateTime.Now.Ticks % 100000000L)
    use file = new System.IO.StreamWriter(fileName)
    file.WriteLine("Оригинальный список:")
    file.WriteLine(originalList |> List.map string |> String.concat "; ")
    file.WriteLine("Обработанный список (квадраты положительных):")
    file.WriteLine(processedList |> List.map string |> String.concat "; ")

    printfn "Результаты сохранены в файл: %s" fileName
    0