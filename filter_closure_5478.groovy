// Замыкание для фильтрации списка
def createFilter = { predicate ->
    return { list ->
        return list.findAll(predicate)
    }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenFilter = createFilter { it % 2 == 0 }
def result = evenFilter(numbers)
println "Отфильтрованный список (четные числа): $result"

def strings = ["apple", "banana", "cherry", "date"]
def longStringFilter = createFilter { it.length() > 5 }
def result2 = longStringFilter(strings)
println "Отфильтрованный список (строки длиной > 5): $result2"