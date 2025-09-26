// Замыкание Groovy для фильтрации списка
def filterByClosure = { predicate ->
    return { list ->
        return list.findAll { item -> predicate(item) }
    }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def isEven = { it % 2 == 0 }
def isPositive = { it > 0 }

def filterEvenNumbers = filterByClosure(isEven)
def filterPositiveNumbers = filterByClosure(isPositive)

println "Original list: $numbers"
println "Even numbers: ${filterEvenNumbers(numbers)}"
println "Positive numbers: ${filterPositiveNumbers(numbers)}"
