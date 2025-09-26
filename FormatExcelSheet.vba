Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet by applying bold headers, borders, and auto-fitting columns.
    '

    ' Apply bold formatting to the first row (headers)
    Rows("1:1").Select
    Selection.Font.Bold = True

    ' Select the used range of the sheet
    Cells.Select
    Selection.Borders.LineStyle = xlContinuous
    Selection.Borders.Weight = xlThin

    ' Auto-fit all columns
    Columns.AutoFit

    ' Optional: Add a title in cell A1 and make it larger
    Range("A1").Select
    Selection.Value = "Formatted Report"
    Selection.Font.Size = 14
    Selection.Font.Bold = True

    ' Deselect to clean up
    ActiveSheet.Range("A2").Select

End Sub