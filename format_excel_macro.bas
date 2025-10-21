Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 146) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns (if any) - assuming dates might be in columns with "date" in header
    Dim i As Integer
    For i = 1 To ws.UsedRange.Columns.Count
        If InStr(LCase(Cells(1, i).Value), "date") > 0 Then
            Columns(i).NumberFormat = "mm/dd/yyyy"
        End If
    Next i
    
    ' Format currency columns (if any) - assuming currency might be in columns with "price", "cost", "amount" in header
    For i = 1 To ws.UsedRange.Columns.Count
        If InStr(LCase(Cells(1, i).Value), "price") > 0 Or _
           InStr(LCase(Cells(1, i).Value), "cost") > 0 Or _
           InStr(LCase(Cells(1, i).Value), "amount") > 0 Then
            Columns(i).NumberFormat = "$#,##0.00"
        End If
    Next i
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub