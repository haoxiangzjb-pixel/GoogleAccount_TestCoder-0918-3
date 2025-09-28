Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' Formats the active Excel sheet with a title, headers, and basic styling.
    '

    ' Set the title in cell A1
    Range("A1").Value = "Monthly Sales Report"
    Range("A1").Font.Bold = True
    Range("A1").Font.Size = 16
    Range("A1").Interior.Color = RGB(79, 129, 189)
    Range("A1").Font.Color = RGB(255, 255, 255)
    Range("A1").HorizontalAlignment = xlCenter
    Range("A1").MergeArea.Merge

    ' Set the headers in row 3
    Cells(3, 1).Value = "Product"
    Cells(3, 2).Value = "Q1 Sales"
    Cells(3, 3).Value = "Q2 Sales"
    Cells(3, 4).Value = "Q3 Sales"
    Cells(3, 5).Value = "Q4 Sales"
    Cells(3, 6).Value = "Total"

    ' Format the header row
    With Range("A3:F3")
        .Font.Bold = True
        .Interior.Color = RGB(217, 225, 242)
        .Borders.LineStyle = xlContinuous
    End With

    ' Auto-fit the columns
    Columns("A:F").AutoFit

    ' Add some sample data
    Cells(4, 1).Value = "Widget A"
    Cells(5, 1).Value = "Widget B"
    Cells(6, 1).Value = "Gadget C"

    ' Example sales figures
    Cells(4, 2).Value = 10000
    Cells(4, 3).Value = 12000
    Cells(4, 4).Value = 11000
    Cells(4, 5).Value = 13000
    Cells(5, 2).Value = 8000
    Cells(5, 3).Value = 9500
    Cells(5, 4).Value = 10000
    Cells(5, 5).Value = 11500
    Cells(6, 2).Value = 15000
    Cells(6, 3).Value = 14000
    Cells(6, 4).Value = 16000
    Cells(6, 5).Value = 17000

    ' Calculate totals
    Range("F4").Formula = "=SUM(B4:E4)"
    Range("F5").Formula = "=SUM(B5:E5)"
    Range("F6").Formula = "=SUM(B6:E6)"

    ' Format the data area
    With Range("A3:F6")
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With

    ' Format the total row
    With Range("B6:F6")
        .Font.Bold = True
        .Interior.Color = RGB(217, 225, 242)
    End With

End Sub