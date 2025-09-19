// Groovy script to iterate over a list and print each item
def myList = ['apple', 'banana', 'cherry', 'date', 'elderberry']

println "Iterating over the list:"
myList.each { item ->
    println "Item: ${item}"
}

println "\nUsing for loop:"
for (item in myList) {
    println "Item: ${item}"
}