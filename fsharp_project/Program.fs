open System

// Функция для обработки списка чисел: вычисляет квадраты четных чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x % 2 = 0) // Фильтруем четные числа
    |> List.map (fun x -> x * x)         // Вычисляем квадрат

[<EntryPoint>]
let main argv =
    let originalList = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    let processedList = processNumbers originalList

    printfn "Оригинальный список: %A" originalList
    printfn "Обработанный список (квадраты четных чисел): %A" processedList

    // Генерация случайного имени файла
    let random = Random()
    let fileName = sprintf "output_%d.txt" (random.Next(1000, 9999))

    // Сохранение результата в файл
    try
        System.IO.File.WriteAllLines(fileName, [|
            sprintf "Оригинальный список: %A" originalList
            sprintf "Обработанный список (квадраты четных чисел): %A" processedList
        |])
        printfn "Результаты сохранены в файл: %s" fileName
    with
        | ex -> eprintfn "Ошибка при записи в файл: %s" ex.Message

    0 // Возврат кода завершения