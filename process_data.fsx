open System
open System.IO
open System.Text

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let random = Random()
    let chars = [| '0'..'9' |] |> Array.append [| 'A'..'Z' |]
    let randomPart = 
        [1..8] 
        |> List.map (fun _ -> chars.[random.Next(0, chars.Length)])
        |> Array.ofList
        |> System.String
    sprintf "data_%s%s" randomPart extension

// Função para processar dados usando pipeline
let processDataPipeline (data: string list) =
    data
    |> List.map (fun s -> s.Trim()) // Remove espaços em branco
    |> List.filter (fun s -> s.Length > 0) // Filtra strings vazias
    |> List.map (fun s -> s.ToUpper()) // Converte para maiúsculas
    |> List.sort // Ordena alfabeticamente
    |> List.mapi (fun i s -> sprintf "%d: %s" (i + 1) s) // Adiciona índice

// Função para salvar dados em arquivo com nome aleatório
let saveDataToFile (data: string list) =
    let fileName = generateRandomFileName ".txt"
    let content = String.concat "\n" data
    File.WriteAllText(fileName, content, Encoding.UTF8)
    fileName

// Exemplo de uso
let sampleData = [
    "  hello  "
    "world"
    ""
    "fsharp"
    "  pipeline  "
    "example"
    ""
    "data processing"
]

let processedData = sampleData |> processDataPipeline
let outputFileName = processedData |> saveDataToFile

printfn "Dados processados e salvos no arquivo: %s" outputFileName
printfn "Conteúdo do arquivo:"
processedData |> List.iter (printfn "%s")