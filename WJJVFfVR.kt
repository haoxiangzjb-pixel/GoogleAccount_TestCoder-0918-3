/**
 * Функция для фильтрации списка строк.
 * В данном примере фильтр исключает пустые строки и строки, длина которых менее 3 символов.
 *
 * @param inputList Список строк для фильтрации.
 * @return Отфильтрованный список строк.
 */
fun filterStrings(inputList: List<String>): List<String> {
    return inputList.filter { it.isNotEmpty() && it.length >= 3 }
}

// Пример использования
fun main() {
    val strings = listOf("hello", "", "hi", "Kotlin", "a", "filter", "")
    val filteredStrings = filterStrings(strings)
    println(filteredStrings) // Выведет: [hello, hi, Kotlin, filter]
}