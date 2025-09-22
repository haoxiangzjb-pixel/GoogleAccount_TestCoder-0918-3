Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with various styling options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format the header row
    With ws.Range("A1:D1")
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(200, 200, 200)
        .Borders.LineStyle = xlContinuous
    End With
    
    ' Format the data range
    With ws.Range("A2:D10")
        .Borders.LineStyle = xlContinuous
        .Columns.AutoFit
    End With
    
    ' Center align all cells
    ws.Range("A1:D10").HorizontalAlignment = xlCenter
    
    ' Add a title
    ws.Range("A1").EntireRow.Insert
    ws.Range("A1:D1").Merge
    ws.Range("A1").Value = "Sales Data Report"
    ws.Range("A1").Font.Bold = True
    ws.Range("A1").Font.Size = 16
    ws.Range("A1").HorizontalAlignment = xlCenter
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    MsgBox "Sheet formatting complete!"
End Sub