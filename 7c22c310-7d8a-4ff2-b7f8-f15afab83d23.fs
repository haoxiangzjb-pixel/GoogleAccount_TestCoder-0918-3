// F# Program to Process a List of Numbers
// This program takes a list of integers, calculates their squares,
// and prints the results.

let processNumbers (numbers: int list) : int list =
    numbers |> List.map (fun x -> x * x)

[<EntryPoint>]
let main argv =
    let inputList = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    let processedList = processNumbers inputList
    printfn "Original list: %A" inputList
    printfn "Squared list: %A" processedList
    0 // Return an integer exit code