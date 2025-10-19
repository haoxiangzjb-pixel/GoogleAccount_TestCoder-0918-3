/**
 * Функция, которая фильтрует список строк по заданному критерию
 * @param strings Список строк для фильтрации
 * @param filterCondition Условие фильтрации строк
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, filterCondition: (String) -> Boolean): List<String> {
    return strings.filter(filterCondition)
}

// Пример использования
fun main() {
    val stringList = listOf("apple", "banana", "cherry", "date", "elderberry")
    val filteredList = filterStrings(stringList) { it.length > 5 } // фильтр: длина строки > 5
    println("Отфильтрованный список: $filteredList")
    
    val filteredByPrefix = filterStrings(stringList) { it.startsWith('a') } // фильтр: начинается с 'a'
    println("Строки, начинающиеся с 'a': $filteredByPrefix")
}