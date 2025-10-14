open System

// Пример обработки списка чисел: вычисление квадратов и фильтрация четных
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x) // Возведение в квадрат
    |> List.filter (fun x -> x % 2 = 0) // Оставить только четные

[<EntryPoint>]
let main argv =
    let originalList = [1; 2; 3; 4; 5; 6]
    let processedList = processNumbers originalList

    printfn "Оригинальный список: %A" originalList
    printfn "Обработанный список (квадраты, только четные): %A" processedList

    // Сохранение результата в файл со случайным именем
    let fileName = sprintf "results_%d.txt" (DateTime.Now.Ticks % 1000000L)
    use file = new System.IO.StreamWriter(fileName)
    file.WriteLine(sprintf "Оригинальный список: %A" originalList)
    file.WriteLine(sprintf "Обработанный список: %A" processedList)

    printfn "Результаты сохранены в файл: %s" fileName
    0