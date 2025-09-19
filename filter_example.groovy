// Groovy script with closure for filtering lists
// This script demonstrates a closure that filters even numbers from a list

// Define a list of numbers
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Define a closure for filtering even numbers
def filterEven = { it % 2 == 0 }

// Apply the filter closure to the list
def evenNumbers = numbers.findAll(filterEven)

// Print the results
println "Original list: ${numbers}"
println "Even numbers: ${evenNumbers}"

// Alternative: more complex filter closure
def complexFilter = { it > 5 && it % 2 != 0 }

// Apply the complex filter
def filteredNumbers = numbers.findAll(complexFilter)

println "Numbers greater than 5 and odd: ${filteredNumbers}"