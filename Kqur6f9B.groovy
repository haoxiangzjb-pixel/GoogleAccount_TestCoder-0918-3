// Замыкание для фильтрации списка чисел, возвращающее только четные числа
def filterEvenNumbers = { list ->
    list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEvenNumbers(numbers)

println "Оригинальный список: $numbers"
println "Отфильтрованный список (четные числа): $evenNumbers"

// Замыкание для фильтрации строк по длине
def filterByLength = { minLength, list ->
    list.findAll { it.length() >= minLength }
}

def words = ["cat", "elephant", "dog", "hippopotamus", "ant"]
def longWords = filterByLength(5, words)

println "Оригинальный список: $words"
println "Отфильтрованный список (длина >= 5): $longWords"