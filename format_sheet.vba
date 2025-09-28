Sub FormatSheet()
    ' Set the active sheet, or specify a sheet by name
    Dim ws As Worksheet
    Set ws = ActiveSheet ' Or use: Set ws = ThisWorkbook.Worksheets("Sheet1")

    ' Format headers in row 1
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
        .HorizontalAlignment = xlCenter
    End With

    ' Auto-fit all columns
    ws.Columns.AutoFit

    ' Format the used range border
    ws.UsedRange.Borders.LineStyle = xlContinuous

    ' Example: Format a specific range (A1:D10) if needed
    ' With ws.Range("A1:D10")
    '     .Borders.LineStyle = xlContinuous
    '     .Interior.Color = RGB(255, 255, 255) ' White background
    ' End With

End Sub