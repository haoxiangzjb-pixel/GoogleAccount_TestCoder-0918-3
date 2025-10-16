Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Format column widths
    ws.Columns("A:E").AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows
    Dim i As Long
    Dim lastRow As Long
    lastRow = ws.UsedRange.Rows.Count
    
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(217, 225, 242) ' Light blue for alternate rows
    Next i
    
    ' Format date columns if any (assuming column C might be dates)
    On Error Resume Next
    ws.Columns("C:C").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub