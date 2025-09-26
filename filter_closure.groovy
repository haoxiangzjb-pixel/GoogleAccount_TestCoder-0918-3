// Замыкание для фильтрации списка
def filterClosure = { List list, Closure condition ->
    return list.findAll(condition)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Original list: $numbers"
println "Even numbers: $evenNumbers"

def strings = ["apple", "banana", "cherry", "date"]
def longStrings = filterClosure(strings) { it.length() > 5 }
println "Original strings: $strings"
println "Long strings (length > 5): $longStrings"