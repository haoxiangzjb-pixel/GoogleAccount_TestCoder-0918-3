Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Disable screen updating for faster execution
    Application.ScreenUpdating = False
    Application.Calculation = xlCalculationManual
    
    ' Format headers in row 1
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns.AutoFit
    
    ' Add borders to used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (assuming potential date columns)
    Dim cell As Range
    For Each cell In UsedRange
        If IsDate(cell.Value) And cell.Value <> "" Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Apply alternating row colors
    Dim lastRow As Long, lastCol As Long
    lastRow = ActiveSheet.UsedRange.Row + ActiveSheet.UsedRange.Rows.Count - 1
    lastCol = ActiveSheet.UsedRange.Column + ActiveSheet.UsedRange.Columns.Count - 1
    
    Dim i As Long
    For i = 2 To lastRow ' Start from row 2 to skip headers
        If i Mod 2 = 0 Then ' Even rows
            Range(Cells(i, 1), Cells(i, lastCol)).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    ' Adjust column widths for better readability
    Columns("A:D").ColumnWidth = 15
    Columns("E:H").ColumnWidth = 12
    Columns("I:L").ColumnWidth = 10
    
    ' Re-enable screen updating
    Application.ScreenUpdating = True
    Application.Calculation = xlCalculationAutomatic
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub