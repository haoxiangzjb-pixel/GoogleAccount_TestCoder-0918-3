// Ejemplos de cadenas interpoladas en Groovy

def nombre = "Groovy"
def version = "4.0"
def year = 2024

// Interpolación básica con $
def saludo = "Bienvenido a ${nombre} versión ${version}"
println saludo

// Interpolación con expresiones matemáticas
def a = 15
def b = 27
def resultado = "La suma de ${a} + ${b} es ${a + b}"
println resultado

// Interpolación con métodos
def texto = "hola mundo"
def mayusculas = "Texto transformado: ${texto.toUpperCase()}"
println mayusculas

// Interpolación en strings multilínea
def mensaje = """
    Hola, soy ${nombre}.
    Este es un ejemplo de cadena interpolada
    creada en el año ${year}.
    El doble de 50 es ${50 * 2}.
"""
println mensaje

// Interpolación con listas
def lenguajes = ["Java", "Groovy", "Kotlin"]
def lista = "Lenguajes JVM: ${lenguajes.join(', ')}"
println lista
