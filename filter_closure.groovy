// Замыкание для фильтрации списка чисел по заданному условию (например, больше 5)
def filterClosure = { List list, Closure condition ->
    return list.findAll(condition)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def filteredNumbers = filterClosure(numbers) { it > 5 }

println "Исходный список: $numbers"
println "Отфильтрованный список (x > 5): $filteredNumbers"

// Замыкание можно использовать и с другими типами данных и условиями
def words = ["apple", "banana", "cherry", "date"]
def longWords = filterClosure(words) { it.length() > 5 }

println "Исходный список слов: $words"
println "Отфильтрованный список (длина > 5): $longWords"