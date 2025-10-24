fun filterStrings(list: List<String>, minLength: Int = 3): List<String> {
    return list.filter { it.length > minLength }
}

// Пример использования
fun main() {
    val strings = listOf("a", "hello", "kt", "Kotlin", "filter", "")
    val filtered = filterStrings(strings)
    println(filtered) // Вывод: [hello, Kotlin, filter]
}