Sub ArmazenarDadosEmArrayESalvar()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Define a planilha ativa (pode ser alterada conforme necessário)
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Encontra a última linha e coluna com dados
    ultimaLinha = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Redimensiona o array para armazenar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preenche o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gera um nome de arquivo aleatório
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".xlsx"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Cria um novo workbook para salvar os dados
    Dim novoWB As Workbook
    Set novoWB = Workbooks.Add
    
    ' Cola os dados do array na nova planilha
    With novoWB.Sheets(1)
        .Range(.Cells(1, 1), .Cells(ultimaLinha, ultimaColuna)).Value = dadosArray
    End With
    
    ' Salva o novo arquivo com o nome aleatório
    novoWB.SaveAs Filename:=caminhoArquivo
    novoWB.Close SaveChanges:=False
    
    ' Mensagem de confirmação
    MsgBox "Dados armazenados em array e salvos com sucesso no arquivo: " & nomeArquivo
End Sub

Sub ExemploPreenchimentoDados()
    ' Sub para preencher a planilha ativa com dados de exemplo
    Dim i As Long, j As Long
    
    ' Preenche células com dados de exemplo
    For i = 1 To 10
        For j = 1 To 5
            ActiveSheet.Cells(i, j).Value = "Dado_" & i & "_" & j
        Next j
    Next i
    
    ' Adiciona cabeçalhos
    For j = 1 To 5
        ActiveSheet.Cells(1, j).Value = "Coluna " & j
    Next j
End Sub