/**
 * Filters a list of strings based on the provided predicate.
 * 
 * @param strings The list of strings to filter
 * @param predicate A function that takes a string and returns true if it should be included in the result
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage:
fun main() {
    val originalList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that start with 'a'
    val filteredList1 = filterStrings(originalList) { it.startsWith('a') }
    println("Strings starting with 'a': $filteredList1")
    
    // Filter strings with length greater than 5
    val filteredList2 = filterStrings(originalList) { it.length > 5 }
    println("Strings with length > 5: $filteredList2")
    
    // Filter strings containing 'e'
    val filteredList3 = filterStrings(originalList) { it.contains('e') }
    println("Strings containing 'e': $filteredList3")
}