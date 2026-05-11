// Ejemplo del uso del tipo Option en F# para manejar valores nulos

// En F#, el tipo 'option' es una forma segura de representar valores que pueden estar presentes o ausentes
// Evita el uso de null y previene NullReferenceException

// Definición básica: Some(valor) o None
let ejemploSome = Some(42)
let ejemploNone = None

// Función que retorna un option en lugar de null
let encontrarUsuario (id: int) : string option =
    match id with
    | 1 -> Some("Ana")
    | 2 -> Some("Carlos")
    | _ -> None

// Pattern matching con option
let mostrarUsuario (usuario: string option) =
    match usuario with
    | Some(nombre) -> printfn "Usuario encontrado: %s" nombre
    | None -> printfn "Usuario no encontrado"

// Uso de Option.map para transformar valores opcionales
let obtenerLongitudNombre (usuario: string option) : int option =
    usuario |> Option.map (fun nombre -> nombre.Length)

// Uso de Option.defaultValue para proporcionar un valor por defecto
let obtenerNombreSeguro (usuario: string option) : string =
    usuario |> Option.defaultValue "Desconocido"

// Conversión segura de null a option
let convertirNullAOption (valor: string) : string option =
    if valor = null then None else Some(valor)

// Ejemplo de cadena de operaciones seguras con option
let procesarUsuario (id: int) =
    encontrarUsuario id
    |> Option.map (fun nombre -> nombre.ToUpper())
    |> Option.defaultValue "USUARIO NO ENCONTRADO"

// Demostración
[<EntryPoint>]
let main argv =
    printfn "=== Ejemplos del tipo Option en F# ===\n"
    
    // Ejemplo 1: Pattern matching básico
    printfn "Ejemplo 1 - Pattern matching:"
    mostrarUsuario (Some("María"))
    mostrarUsuario None
    printfn ""
    
    // Ejemplo 2: Búsqueda que puede fallar
    printfn "Ejemplo 2 - Búsqueda de usuarios:"
    let usuario1 = encontrarUsuario 1
    let usuario3 = encontrarUsuario 3
    mostrarUsuario usuario1
    mostrarUsuario usuario3
    printfn ""
    
    // Ejemplo 3: Transformación con map
    printfn "Ejemplo 3 - Transformación con Option.map:"
    let longitud1 = obtenerLongitudNombre (Some("Roberto"))
    let longitud2 = obtenerLongitudNombre None
    printfn "Longitud del nombre: %A" longitud1
    printfn "Longitud del nombre (None): %A" longitud2
    printfn ""
    
    // Ejemplo 4: Valor por defecto
    printfn "Ejemplo 4 - Valor por defecto:"
    let nombre1 = obtenerNombreSeguro (Some("Lucía"))
    let nombre2 = obtenerNombreSeguro None
    printfn "Nombre seguro 1: %s" nombre1
    printfn "Nombre seguro 2: %s" nombre2
    printfn ""
    
    // Ejemplo 5: Conversión desde null
    printfn "Ejemplo 5 - Conversión desde null:"
    let valorConNull: string = null
    let opcion1 = convertirNullAOption "Hola"
    let opcion2 = convertirNullAOption valorConNull
    printfn "De string a option (con valor): %A" opcion1
    printfn "De string a option (desde null): %A" opcion2
    printfn ""
    
    // Ejemplo 6: Cadena de operaciones
    printfn "Ejemplo 6 - Cadena de operaciones:"
    let resultado1 = procesarUsuario 1
    let resultado2 = procesarUsuario 99
    printfn "Resultado 1: %s" resultado1
    printfn "Resultado 2: %s" resultado2
    printfn ""
    
    printfn "El tipo Option proporciona seguridad contra null sin sacrificar expresividad."
    0
