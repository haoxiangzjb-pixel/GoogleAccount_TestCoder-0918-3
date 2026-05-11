// Closure para manipular coleções em Groovy
def manipularColecao = { Collection colecao ->
    println "Coleção original: ${colecao}"
    
    // Filter: elementos maiores que 5
    def filtrados = colecao.findAll { it > 5 }
    println "Filtrados (maiores que 5): ${filtrados}"
    
    // Map: multiplicar cada elemento por 2
    def mapeados = colecao.collect { it * 2 }
    println "Mapeados (x2): ${mapeados}"
    
    // Sum: soma de todos os elementos
    def soma = colecao.sum()
    println "Soma: ${soma}"
    
    // Any: verifica se existe algum elemento maior que 10
    def existeMaiorQue10 = colecao.any { it > 10 }
    println "Existe elemento > 10? ${existeMaiorQue10}"
    
    // Count: conta quantos elementos são pares
    def quantidadePares = colecao.count { it % 2 == 0 }
    println "Quantidade de pares: ${quantidadePares}"
    
    return [
        original: colecao,
        filtrados: filtrados,
        mapeados: mapeados,
        soma: soma,
        existeMaiorQue10: existeMaiorQue10,
        quantidadePares: quantidadePares
    ]
}

// Exemplo de uso
def numeros = [1, 3, 5, 7, 9, 11, 13]
def resultado = manipularColecao(numeros)

println "\nResultado completo:"
println resultado
