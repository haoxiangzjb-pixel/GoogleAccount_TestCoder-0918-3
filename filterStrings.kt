fun filterStrings(list: List<String>): List<String> {
    return list.filter { it.startsWith('a') }
}

fun main() {
    val strings = listOf("apple", "banana", "avocado", "cherry", "apricot", "blueberry")
    val filtered = filterStrings(strings)
    println("Filtered strings: $filtered")
}