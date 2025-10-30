// Ejemplo de uso del tipo Option en F# para manejar valores nulos

// Definir una función que puede devolver un valor o nada
let dividir x y =
    if y <> 0 then
        Some (x / y)
    else
        None

// Uso del tipo Option para evitar valores nulos
let resultado1 = dividir 10 2  // Devuelve Some 5
let resultado2 = dividir 10 0  // Devuelve None

printfn "Resultado 1: %A" resultado1  // Imprime: Some 5
printfn "Resultado 2: %A" resultado2  // Imprime: None

// Patrón de coincidencia para manejar valores Option
match resultado1 with
| Some valor -> printfn "El resultado es: %d" valor
| None -> printfn "No hay resultado disponible"

match resultado2 with
| Some valor -> printfn "El resultado es: %d" valor
| None -> printfn "No hay resultado disponible"

// Función auxiliar para convertir Option a string
let optionToString opt =
    match opt with
    | Some valor -> string valor
    | None -> "Ningún valor"

printfn "Resultado 1 como string: %s" (optionToString resultado1)
printfn "Resultado 2 como string: %s" (optionToString resultado2)

// Trabajar con listas de valores Option
let listaOpciones = [Some 1; None; Some 3; Some 4; None; Some 6]
let valores = List.choose id listaOpciones  // Extrae solo los Some
printfn "Valores extraídos: %A" valores  // Imprime: [1; 3; 4; 6]

// Usar Option.map para transformar valores dentro de Option
let sumarCinco opt = Option.map (fun x -> x + 5) opt
printfn "Sumando 5 a resultado1: %A" (sumarCinco resultado1)  // Imprime: Some 10
printfn "Sumando 5 a resultado2: %A" (sumarCinco resultado2)  // Imprime: None