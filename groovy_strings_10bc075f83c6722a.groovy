def nombre = "Groovy"
def version = "4.0"
def caracteristica = "cadenas interpoladas"

// Interpolación básica con $
println "Bienvenido a ${nombre} ${version}"

// Interpolación con expresiones
def suma = 10 + 5
println "La suma de 10 + 5 es ${suma}"

// Interpolación con métodos
def texto = "hola mundo"
println "Texto en mayúsculas: ${texto.toUpperCase()}"

// Interpolación en múltiples líneas
def mensaje = """
    Este es un ejemplo de ${caracteristica} en ${nombre}.
    Podemos incluir expresiones como: ${2 * 3 + 1}
    Y llamar métodos: ${'groovy'.capitalize()}
"""

println mensaje
