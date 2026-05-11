// Ejemplo del uso del tipo Option en F# para manejar valores nulos

// El tipo Option<'T> en F# es una forma segura de manejar valores que pueden ser nulos.
// Tiene dos casos:
//   - Some(value): cuando hay un valor válido
//   - None: cuando no hay valor (equivalente a null pero más seguro)

// Función que puede retornar un valor o None
let encontrarElemento (lista: int list) (valor: int) : int option =
    if List.contains valor lista then
        Some(valor)
    else
        None

// Función que procesa un valor opcional
let procesarValor (opcion: int option) : string =
    match opcion with
    | Some(v) -> $"El valor es: {v}"
    | None -> "No se encontró ningún valor"

// Ejemplo de uso
let numeros = [1; 2; 3; 4; 5]

let resultado1 = encontrarElemento numeros 3
let resultado2 = encontrarElemento numeros 10

printfn "%s" (procesarValor resultado1)  // Imprime: El valor es: 3
printfn "%s" (procesarValor resultado2)  // Imprime: No se encontró ningún valor

// Usando Option.map para transformar valores opcionales
let duplicar x = x * 2

let resultadoDuplicado = 
    resultado1 
    |> Option.map duplicar
    |> Option.defaultValue 0  // Si es None, usa 0 como valor por defecto

printfn "Resultado duplicado: %d" resultadoDuplicado  // Imprime: 6

// Evitando NullReferenceException con Option
let obtenerLongitud (cadena: string option) : int =
    match cadena with
    | Some(s) when not (System.String.IsNullOrEmpty(s)) -> s.Length
    | _ -> 0

let texto1 = Some("Hola Mundo")
let texto2 = None

printfn "Longitud 1: %d" (obtenerLongitud texto1)  // Imprime: 10
printfn "Longitud 2: %d" (obtenerLongitud texto2)  // Imprime: 0

printfn "\nEl tipo Option en F# proporciona una manera segura y funcional de manejar valores opcionales sin usar null."
