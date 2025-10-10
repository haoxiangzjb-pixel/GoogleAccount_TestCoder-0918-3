// Замыкание для фильтрации списка
def filterNumbers = { list ->
    return list.findAll { it instanceof Number && it > 0 }
}

// Пример использования
def mixedList = [1, -2, 'hello', 3.14, 0, 'world', 42]
def filteredList = filterNumbers(mixedList)

println "Original list: $mixedList"
println "Filtered list (positive numbers): $filteredList"
