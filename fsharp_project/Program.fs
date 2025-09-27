open System

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0)  // Оставить только положительные
    |> List.map (fun x -> x * x)     // Возвести в квадрат
    |> List.sort                     // Отсортировать по возрастанию

[<EntryPoint>]
let main argv =
    let inputNumbers = [ -2; 5; -1; 3; 8; 0; 4 ]
    let processedNumbers = processNumbers inputNumbers
    printfn "Original list: %A" inputNumbers
    printfn "Processed list (positive, squared, sorted): %A" processedNumbers

    // Сохранить результат в файл со случайным именем
    let fileName = sprintf "output_%d.txt" (DateTime.Now.Ticks % 100000L)
    use file = new System.IO.StreamWriter(fileName)
    file.WriteLine("Original list:")
    file.WriteLine(inputNumbers |> String.concat ", ")
    file.WriteLine("Processed list (positive, squared, sorted):")
    file.WriteLine(processedNumbers |> String.concat ", ")
    
    printfn "Results saved to %s" fileName
    0 // Возвратить код завершения 0