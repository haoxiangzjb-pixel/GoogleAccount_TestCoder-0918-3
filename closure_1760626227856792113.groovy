// Замыкание для фильтрации списка, оставляющее только четные числа
def filterEven = { list ->
    list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEven(numbers)
println "Оригинальный список: $numbers"
println "Четные числа: $evenNumbers"

// Замыкание также можно использовать для других типов данных, например, если список строк можно фильтровать по длине
def filterByLength = { list, minLength ->
    list.findAll { it.length() >= minLength }
}

def words = ["apple", "hi", "banana", "to", "cherry"]
def longWords = filterByLength(words, 4)
println "Слова с длиной >= 4: $longWords"