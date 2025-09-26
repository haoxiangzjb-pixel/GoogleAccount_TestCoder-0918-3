Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet by applying bold headers, borders, and auto-fitting columns.
    '

    ' Apply bold formatting to the first row (headers)
    Rows("1:1").Select
    Selection.Font.Bold = True

    ' Select the used range on the sheet
    ActiveSheet.UsedRange.Select

    ' Apply borders to the selected range
    With Selection.Borders
        .LineStyle = xlContinuous
        .ColorIndex = 0
        .TintAndShade = 0
        .Weight = xlThin
    End With

    ' Auto-fit the column widths
    ActiveSheet.UsedRange.Columns.AutoFit

    ' Optional: Add a title in cell A1 and make it larger
    ' Range("A1").Select
    ' ActiveCell.FormulaR1C1 = "Formatted Report"
    ' Selection.Font.Size = 14
    ' Selection.Font.Bold = True

End Sub