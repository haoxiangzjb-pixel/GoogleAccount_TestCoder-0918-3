#!/usr/bin/env groovy

// Criando um closure para manipular coleções
def processCollection = { collection, operation ->
    return collection.collect(operation)
}

// Exemplo de uso do closure para manipular diferentes tipos de coleções
def numbers = [1, 2, 3, 4, 5]
def strings = ['apple', 'banana', 'cherry', 'date']

println "Coleção original de números: ${numbers}"

// Usando o closure para dobrar os valores
def doubled = processCollection(numbers) { it * 2 }
println "Números dobrados: ${doubled}"

// Usando o closure para filtrar números pares
def evens = numbers.findAll { it % 2 == 0 }
println "Números pares: ${evens}"

// Usando o closure para transformar strings
def upperCaseStrings = processCollection(strings) { it.toUpperCase() }
println "Strings em maiúsculas: ${upperCaseStrings}"

// Outro exemplo com closure para somar
def sumClosure = { list -> list.sum() }
def sum = sumClosure(numbers)
println "Soma dos números: ${sum}"

// Demonstração de closure com map
def mapCollection = { map, operation -> 
    def result = [:]
    map.each { key, value ->
        result[key] = operation(value)
    }
    return result
}

def sampleMap = [a: 1, b: 2, c: 3]
def squaredMap = mapCollection(sampleMap) { it * it }
println "Map com valores ao quadrado: ${squaredMap}"