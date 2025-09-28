fun filterStrings(inputList: List<String>): List<String> {
    return inputList.filter { it.length > 5 }
}

// Пример использования
val originalList = listOf("яблоко", "кот", "электроника", "собака", "дом", "программирование")
val filteredList = filterStrings(originalList)

println("Оригинальный список: $originalList")
println("Отфильтрованный список (длина > 5): $filteredList")