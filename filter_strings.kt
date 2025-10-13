fun filterStrings(list: List<String>, predicate: (String) -> Boolean): List<String> {
    return list.filter(predicate)
}

fun main() {
    val strings = listOf("hello", "world", "123", "kotlin", "!")
    val filtered = filterStrings(strings) { it.length > 3 }
    println(filtered) // Выведет: [hello, world, kotlin]
}