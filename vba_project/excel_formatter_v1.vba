Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format the header row
    With ws.Range("A1:E1")
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(200, 200, 200)
        .Borders.LineStyle = xlContinuous
    End With
    
    ' Auto-fit columns
    ws.Columns("A:E").AutoFit
    
    ' Add borders to all cells in the used range
    ws.UsedRange.Borders.LineStyle = xlContinuous
    ws.UsedRange.Borders.Weight = xlThin
    
    ' Center align all cells
    ws.UsedRange.HorizontalAlignment = xlCenter
    
    ' Format numbers in column C as currency if they are numbers
    Dim lastRow As Long
    lastRow = ws.Cells(ws.Rows.Count, "C").End(xlUp).Row
    
    Dim i As Long
    For i = 2 To lastRow
        If IsNumeric(ws.Cells(i, 3).Value) Then
            ws.Cells(i, 3).NumberFormat = "$#,##0.00"
        End If
    Next i
    
    ' Apply alternating row colors
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Range("A" & i & ":E" & i).Interior.Color = RGB(240, 240, 240)
        Else
            ws.Range("A" & i & ":E" & i).Interior.Color = xlNone
        End If
    Next i
    
    MsgBox "Sheet formatting complete!"
End Sub