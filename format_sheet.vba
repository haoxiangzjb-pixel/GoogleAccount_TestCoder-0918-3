Sub FormatSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet ' Or use a specific sheet, e.g., ThisWorkbook.Worksheets("Sheet1")

    ' Format headers in row 1
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
        .HorizontalAlignment = xlCenter
    End With

    ' Auto-fit column widths
    ws.Columns.AutoFit

    ' Add borders to the used range
    ws.UsedRange.Borders.LineStyle = xlContinuous

    ' Format numbers in column B (assuming they are numeric)
    ' This example formats them as numbers with 2 decimal places
    ws.Columns("B:B").NumberFormat = "0.00"

    ' Set the column width for column A
    ws.Columns("A:A").ColumnWidth = 25

    MsgBox "Formatting Complete!"
End Sub