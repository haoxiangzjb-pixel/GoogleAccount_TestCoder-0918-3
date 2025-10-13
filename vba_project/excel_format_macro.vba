' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro applies basic formatting to the active sheet.
    '

    ' Set the font name and size for the entire sheet
    Cells.Font.Name = "Calibri"
    Cells.Font.Size = 11

    ' Auto-fit all columns
    Columns.AutoFit

    ' Format the header row (Row 1) if it exists
    If Cells(1, 1).Value <> "" Then
        With Rows(1)
            .Font.Bold = True
            .Interior.Color = RGB(217, 225, 242) ' Light blue background
            .HorizontalAlignment = xlCenter
        End With
    End If

    ' Add borders to the used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = xlAutomatic
    End With

    ' Format any cells containing dates in the first few columns (A to D)
    Dim dateRng As Range
    Dim c As Range
    On Error Resume Next ' Ignore errors if no dates are found
    Set dateRng = Range("A:D").SpecialCells(xlCellTypeConstants, xlNumbers)
    On Error GoTo 0
    If Not dateRng Is Nothing Then
        For Each c In dateRng
            If IsDate(c.Value) Then
                c.NumberFormat = "mm/dd/yyyy"
            End If
        Next c
    End If

End Sub