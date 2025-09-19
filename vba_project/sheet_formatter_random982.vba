Sub AdvancedExcelFormatting()
    ' This macro applies advanced formatting to an Excel sheet
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Freeze the header row
    ws.Rows("2:2").Select
    ActiveWindow.FreezePanes = True
    
    ' Format header row with gradient fill
    With ws.Range("A1:Z1")
        .Font.Bold = True
        .Font.Color = RGB(255, 255, 255)
        .Interior.Color = RGB(0, 100, 200)
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThick
    End With
    
    ' Auto-filter for the header row
    ws.Range("A1:Z1").AutoFilter
    
    ' Format data rows with alternating colors
    Dim lastRow As Long
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    
    Dim i As Long
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(245, 245, 245)
        Else
            ws.Rows(i).Interior.Color = RGB(255, 255, 255)
        End If
    Next i
    
    ' Format all numbers as number format with thousand separator
    Dim rng As Range
    For Each rng In ws.UsedRange.SpecialCells(xlCellTypeConstants, xlNumbers)
        rng.NumberFormat = "#,##0.00"
    Next rng
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add a chart based on the data (assuming columns A and B have data)
    Dim chartObj As ChartObject
    Set chartObj = ws.ChartObjects.Add(Left:=300, Width:=400, Top:=50, Height:=300)
    With chartObj.Chart
        .SetSourceData Source:=ws.Range("A1:B" & lastRow)
        .ChartType = xlColumnClustered
        .HasTitle = True
        .ChartTitle.Text = "Data Visualization"
    End With
    
    ' Return to cell A1
    ws.Range("A1").Select
    
    MsgBox "Advanced formatting applied successfully!"
End Sub