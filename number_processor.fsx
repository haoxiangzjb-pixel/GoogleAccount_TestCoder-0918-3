open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average numbers
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let evens = List.filter (fun x -> x % 2 = 0) numbers
    
    sprintf """Original list: %A
Sum: %d
Average: %.2f
Max: %d
Min: %d
Squared values: %A
Even numbers: %A
""" numbers sum average max min squared evens

// Generate a random filename
let getRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" fileName extension

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let processedData = processNumbers numbers

// Save to a file with random name
let randomFileName = getRandomFileName ".txt"
File.WriteAllText(randomFileName, processedData)

printfn "Processed data saved to: %s" randomFileName
printfn "%s" processedData