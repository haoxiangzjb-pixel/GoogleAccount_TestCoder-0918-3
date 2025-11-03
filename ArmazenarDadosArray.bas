Sub ArmazenarDadosEmArrayESalvar()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Determinar o intervalo de dados
    ultimaLinha = Cells(Rows.Count, 1).End(xlUp).Row
    ultimaColuna = Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Redimensionar o array para acomodar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preencher o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    nomeArquivo = "Dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar os dados do array em um arquivo de texto
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    
    For i = 1 To UBound(dadosArray, 1)
        Dim linhaTexto As String
        linhaTexto = ""
        
        For j = 1 To UBound(dadosArray, 2)
            If j = 1 Then
                linhaTexto = dadosArray(i, j)
            Else
                linhaTexto = linhaTexto & vbTab & dadosArray(i, j)
            End If
        Next j
        
        Print #fileNum, linhaTexto
    Next i
    
    Close #fileNum
    
    ' Mostrar mensagem de confirmação
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo
End Sub

Sub ExemploPreenchimentoDados()
    ' Esta sub rotina preenche a planilha com dados de exemplo
    ' para demonstração do código principal
    
    Dim i As Long, j As Long
    
    ' Limpar dados anteriores
    Cells.Clear
    
    ' Cabeçalhos
    Cells(1, 1).Value = "Nome"
    Cells(1, 2).Value = "Idade"
    Cells(1, 3).Value = "Cidade"
    
    ' Dados de exemplo
    For i = 2 To 6
        Cells(i, 1).Value = "Pessoa" & (i - 1)
        Cells(i, 2).Value = 20 + (i * 3)
        Cells(i, 3).Value = "Cidade" & (i - 1)
    Next i
End Sub