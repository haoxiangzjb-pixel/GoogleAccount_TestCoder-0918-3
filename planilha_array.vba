' Módulo VBA para demonstrar o uso de arrays para armazenar dados de planilha
' e salvar em um arquivo com nome aleatório

Sub ArmazenarDadosEmArrayESalvar()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim linhas As Long, colunas As Long
    Dim i As Long, j As Long
    Dim novoNomeArquivo As String
    Dim caminhoCompleto As String
    
    ' Definindo o número de linhas e colunas a serem copiadas
    linhas = 10 ' Exemplo: 10 linhas
    colunas = 5 ' Exemplo: 5 colunas
    
    ' Redimensionando o array para armazenar os dados
    ReDim dadosArray(1 To linhas, 1 To colunas)
    
    ' Preenchendo o array com dados da planilha ativa (exemplo: Plan1)
    For i = 1 To linhas
        For j = 1 To colunas
            dadosArray(i, j) = ActiveSheet.Cells(i, j).Value
        Next j
    Next i
    
    ' Gerando um nome de arquivo aleatório
    Randomize
    novoNomeArquivo = "Dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".xlsx"
    
    ' Definindo o caminho completo para o novo arquivo
    caminhoCompleto = ThisWorkbook.Path & "\" & novoNomeArquivo
    
    ' Criando um novo workbook para salvar os dados
    Dim novoWorkbook As Workbook
    Set novoWorkbook = Workbooks.Add
    
    ' Colando os dados do array na nova planilha
    For i = 1 To linhas
        For j = 1 To colunas
            novoWorkbook.Sheets(1).Cells(i, j).Value = dadosArray(i, j)
        Next j
    Next i
    
    ' Salvando o novo workbook com o nome aleatório
    novoWorkbook.SaveAs Filename:=caminhoCompleto
    
    ' Fechando o novo workbook
    novoWorkbook.Close SaveChanges:=False
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso no arquivo: " & novoNomeArquivo
End Sub

Sub ExemploPreenchimentoDados()
    ' Sub para preencher células de exemplo antes de executar o armazenamento em array
    Dim i As Long, j As Long
    
    ' Preenchendo células de exemplo com dados
    For i = 1 To 10
        For j = 1 To 5
            Cells(i, j).Value = "Dado_" & i & "_" & j
        Next j
    Next i
    
    MsgBox "Dados de exemplo preenchidos nas células A1:E10"
End Sub