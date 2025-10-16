Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming row 1 contains headers)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format date columns (if any) - assuming dates might be in columns with "date" in the header
    Dim cell As Range
    For Each cell In ws.Rows(1).UsedRange
        If InStr(LCase(cell.Value), "date") > 0 Then
            ws.Columns(cell.Column).NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format currency columns (if any) - assuming currency might be in columns with "price", "cost", or "amount" in the header
    For Each cell In ws.Rows(1).UsedRange
        If InStr(LCase(cell.Value), "price") > 0 Or _
           InStr(LCase(cell.Value), "cost") > 0 Or _
           InStr(LCase(cell.Value), "amount") > 0 Then
            ws.Columns(cell.Column).NumberFormat = "$#,##0.00"
        End If
    Next cell
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub