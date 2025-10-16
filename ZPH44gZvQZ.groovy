def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Example usage:
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Filtered even numbers: ${evenNumbers}"
