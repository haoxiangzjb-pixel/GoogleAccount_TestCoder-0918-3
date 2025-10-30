Sub SaveArrayToRandomFile()
    ' Declara um array para armazenar os dados da planilha
    Dim dados As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Determina o intervalo de dados na planilha ativa
    ultimaLinha = ActiveSheet.Cells(Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ActiveSheet.Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Armazena os dados em um array
    dados = ActiveSheet.Range(ActiveSheet.Cells(1, 1), ActiveSheet.Cells(ultimaLinha, ultimaColuna)).Value
    
    ' Gera um nome de arquivo aleatório
    nomeArquivo = "Dados_" & Format(Now, "YYYYMMDD_HHMMSS") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salva os dados do array em um arquivo de texto
    Call SaveArrayToFile(dados, caminhoArquivo)
    
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo
End Sub

Sub SaveArrayToFile(ByRef arr As Variant, ByVal filePath As String)
    Dim fileNum As Integer
    Dim i As Long, j As Long
    Dim linha As String
    
    ' Obtém um número de arquivo disponível
    fileNum = FreeFile
    
    ' Abre o arquivo para escrita
    Open filePath For Output As #fileNum
    
    ' Escreve os dados do array no arquivo
    For i = 1 To UBound(arr, 1)  ' Linhas
        linha = ""
        For j = 1 To UBound(arr, 2)  ' Colunas
            linha = linha & arr(i, j)
            If j < UBound(arr, 2) Then
                linha = linha & vbTab  ' Separador de colunas
            End If
        Next j
        Print #fileNum, linha
    Next i
    
    ' Fecha o arquivo
    Close #fileNum
End Sub