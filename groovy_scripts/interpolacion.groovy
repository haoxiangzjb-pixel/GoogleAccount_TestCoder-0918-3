#!/usr/bin/env groovy

// Definir algunas variables para la interpolación
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"

// Usar cadenas interpoladas en Groovy
def mensaje1 = "Hola, mi nombre es ${nombre} ${apellido}"
def mensaje2 = "Tengo ${edad} años y vivo en ${ciudad}"
def mensaje3 = "${nombre} ${apellido} tiene ${edad} años"
def mensaje4 = "El cuadrado de ${edad} es ${edad * edad}"

// Imprimir los mensajes con interpolación
println mensaje1
println mensaje2
println mensaje3
println mensaje4

// Usar interpolación en una cadena multilínea
def mensajeMultilinea = """
Datos personales:
Nombre: ${nombre}
Apellido: ${apellido}
Edad: ${edad}
Ciudad: ${ciudad}
"""

println mensajeMultilinea

// Usar interpolación con expresiones más complejas
def frutas = ["manzana", "pera", "plátano"]
def mensajeFrutas = "Tengo ${frutas.size()} frutas: ${frutas.join(', ')}"

println mensajeFrutas