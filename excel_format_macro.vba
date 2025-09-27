' A VBA macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables for the worksheet and range
    Dim ws As Worksheet
    Dim dataRange As Range
    
    ' Set the active sheet or a specific sheet to the variable ws
    Set ws = ActiveSheet ' You can change this to a specific sheet, e.g., "Sheet1"
    
    ' Example: Format the used range of the sheet
    Set dataRange = ws.UsedRange
    
    ' Format headers (assuming row 1 contains headers)
    With dataRange.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit the column widths
    dataRange.Columns.AutoFit
    
    ' Example: Add borders to the data range
    dataRange.Borders.LineStyle = xlContinuous
    dataRange.Borders.Weight = xlThin
    
    ' Example: Format a specific column (e.g., the second column) as Currency
    ' dataRange.Columns(2).NumberFormat = "$#,##0.00"
    
    MsgBox "Excel sheet formatted successfully!", vbInformation, "Format Complete"
End Sub