' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 140)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Add borders to data range
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    lastCol = Cells(1, Columns.Count).End(xlToLeft).Column
    Range(Cells(1, 1), Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format alternating rows
    Dim i As Long
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242)
    Next i
    
    ' Format numbers with commas
    Dim cell As Range
    For Each cell In Range("A2:Z" & lastRow)
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            cell.NumberFormat = "#,##0.00"
        End If
    Next cell
    
    MsgBox "Formatting complete!"
End Sub