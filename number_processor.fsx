// F# program to process a list of numbers

// Function to calculate the sum of a list
let sumList lst = List.sum lst

// Function to calculate the average of a list
let averageList lst = 
    if List.isEmpty lst then 0.0
    else (float (sumList lst)) / (float (List.length lst))

// Function to find the maximum value in a list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to find the minimum value in a list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to filter positive numbers
let positiveNumbers lst = List.filter (fun x -> x > 0) lst

// Function to square each number in the list
let squareNumbers lst = List.map (fun x -> x * x) lst

// Example list of numbers
let numbers = [1; -2; 3; 4; -5; 6; 7; -8; 9; 10]

// Process the list
let sum = sumList numbers
let average = averageList numbers
let maximum = maxList numbers
let minimum = minList numbers
let positiveOnly = positiveNumbers numbers
let squared = squareNumbers numbers

// Print results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %A" maximum
printfn "Minimum: %A" minimum
printfn "Positive numbers only: %A" positiveOnly
printfn "Squared numbers: %A" squared

// Additional processing: Calculate standard deviation
let stdDevList lst =
    if List.isEmpty lst then 0.0
    else
        let avg = averageList lst
        let variance = lst |> List.map (fun x -> (float x - avg) ** 2.0) |> List.average
        sqrt variance

let stdDev = stdDevList numbers
printfn "Standard deviation: %.2f" stdDev