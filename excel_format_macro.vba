Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet ' Or use a specific sheet, e.g., ThisWorkbook.Worksheets("Sheet1")

    ' Example Formatting Steps:
    ' 1. AutoFit columns A to E
    ws.Columns("A:E").AutoFit

    ' 2. Format the header row (Row 1) with bold and a background color
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
    End With

    ' 3. Add borders to the used range
    ws.UsedRange.Borders.LineStyle = xlContinuous

    ' 4. Format column B (assuming it's dates) as a short date
    ws.Columns("B").NumberFormat = "m/d/yyyy"

    ' 5. Center align text in column C
    ws.Columns("C").HorizontalAlignment = xlHAlignCenter

    MsgBox "Formatting Complete!"
End Sub