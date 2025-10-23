' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternating row colors
    Dim i As Long
    Dim lastRow As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(217, 225, 242) ' Light blue
        End If
    Next i
    
    ' Add borders to the used range
    ws.UsedRange.Borders.LineStyle = xlContinuous
    ws.UsedRange.Borders.Weight = xlThin
    
    ' Format numbers in the sheet
    ws.UsedRange.NumberFormat = "General"
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub

' Optional: Run the formatting automatically when the sheet is activated
Private Sub Worksheet_Activate()
    ' Uncomment the next line if you want formatting to run automatically
    ' Call FormatExcelSheet
End Sub