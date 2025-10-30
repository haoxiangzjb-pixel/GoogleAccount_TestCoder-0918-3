// Closure para manipular coleções em Groovy
def numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Exemplo 1: Usando closure para filtrar números pares
def pares = numeros.findAll { it % 2 == 0 }
println "Números pares: ${pares}"

// Exemplo 2: Usando closure para dobrar os valores
def dobrados = numeros.collect { it * 2 }
println "Números dobrados: ${dobrados}"

// Exemplo 3: Usando closure para somar todos os elementos
def soma = numeros.inject(0) { acc, val -> acc + val }
println "Soma de todos os números: ${soma}"

// Exemplo 4: Criando um closure reutilizável
def multiplicarPor = { fator -> return { numero -> numero * fator } }
def multiplicarPorTres = multiplicarPor(3)
def resultado = numeros.collect(multiplicarPorTres)
println "Números multiplicados por 3: ${resultado}"

// Exemplo 5: Usando closure para transformar e filtrar ao mesmo tempo
def quadradosDosPares = numeros.findAll { it % 2 == 0 }.collect { it ** 2 }
println "Quadrados dos números pares: ${quadradosDosPares}"