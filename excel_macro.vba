Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet by applying bold headers, borders, and auto-fitting columns.
    '

    ' Declare variables
    Dim ws As Worksheet
    Dim lastCol As Long
    Dim lastRow As Long
    
    ' Set the worksheet object to the active sheet
    Set ws = ActiveSheet
    
    ' Find the last used column and row in the sheet
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    
    ' Format the header row (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
    End With
    
    ' Apply borders to the used range
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
    End With
    
    ' Auto-fit all columns in the used range
    ws.Columns.AutoFit
    
    ' Notify the user that the formatting is complete
    MsgBox "Excel sheet formatting complete!", vbInformation, "Format Complete"
    
End Sub