// Closure para manipular coleções em Groovy

// Closure que recebe uma lista e aplica operações de manipulação
def manipularColecao = { Collection colecao ->
    println "Coleção original: ${colecao}"
    
    // Filtrar elementos maiores que 5
    def filtrados = colecao.findAll { it > 5 }
    println "Elementos maiores que 5: ${filtrados}"
    
    // Transformar cada elemento multiplicando por 2
    def transformados = colecao.collect { it * 2 }
    println "Elementos transformados (x2): ${transformados}"
    
    // Somar todos os elementos
    def soma = colecao.sum()
    println "Soma dos elementos: ${soma}"
    
    // Verificar se existe algum elemento par
    def temPar = colecao.any { it % 2 == 0 }
    println "Possui elemento par: ${temPar}"
    
    // Contar elementos pares
    def contagemPares = colecao.count { it % 2 == 0 }
    println "Quantidade de elementos pares: ${contagemPares}"
    
    return [
        original: colecao,
        filtrados: filtrados,
        transformados: transformados,
        soma: soma,
        temPar: temPar,
        contagemPares: contagemPares
    ]
}

// Exemplo de uso
def numeros = [1, 3, 5, 7, 9, 2, 4, 6, 8, 10]
def resultado = manipularColecao(numeros)

println "\n=== Resultado Final ==="
resultado.each { chave, valor ->
    println "${chave}: ${valor}"
}
