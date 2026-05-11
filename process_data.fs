open System
open System.IO

/// Gera um nome de arquivo aleatório
let generateRandomFileName () =
    let random = new Random()
    let guid = Guid.NewGuid().ToString().Substring(0, 8)
    let timestamp = DateTime.Now.Ticks % 100000L
    sprintf "data_%s_%d.txt" guid (int timestamp)

/// Processa uma linha de dado (exemplo: converte para maiúsculas)
let processDataLine (line: string) =
    line.Trim().ToUpper()

/// Filtra linhas vazias
let filterEmptyLines (lines: string list) =
    lines |> List.filter (fun line -> not (String.IsNullOrWhiteSpace(line)))

/// Função principal com pipeline para processar dados e salvar em arquivo
let processAndSaveData (data: string list) (outputPath: string) =
    data
    |> filterEmptyLines                    // Filtra linhas vazias
    |> List.map processDataLine            // Processa cada linha
    |> List.sort                           // Ordena os dados
    |> fun processedData ->                // Prepara para escrever no arquivo
        let fileName = generateRandomFileName ()
        let fullPath = Path.Combine(outputPath, fileName)
        
        // Escreve os dados processados no arquivo
        File.WriteAllLines(fullPath, processedData |> List.toArray)
        
        // Retorna o caminho do arquivo criado
        fullPath

[<EntryPoint>]
let main argv =
    // Dados de exemplo para processamento
    let sampleData = [
        "hello world"
        "  f# programming  "
        ""
        "pipeline processing"
        "   "
        "random file name"
        "data transformation"
    ]
    
    // Diretório de saída (usa o diretório atual se não especificado)
    let outputPath = 
        if argv.Length > 0 then argv.[0] 
        else Directory.GetCurrentDirectory()
    
    // Garante que o diretório existe
    if not (Directory.Exists(outputPath)) then
        Directory.CreateDirectory(outputPath) |> ignore
    
    // Processa e salva os dados usando pipeline
    let createdFile = processAndSaveData sampleData outputPath
    
    printfn "Dados processados e salvos em: %s" createdFile
    printfn "Conteúdo do arquivo:"
    
    // Lê e exibe o conteúdo do arquivo criado
    File.ReadAllLines(createdFile)
    |> Array.iter (fun line -> printfn "  %s" line)
    
    0
