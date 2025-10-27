Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Turn off screen updating for faster execution
    Application.ScreenUpdating = False
    
    ' Format header row (row 1)
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Add borders to the used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format any date columns (assuming common date formats)
    Dim cell As Range
    For Each cell In ActiveSheet.UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format numeric columns
    Dim col As Range
    For Each col In ActiveSheet.UsedRange.Columns
        Dim isNumericCol As Boolean
        isNumericCol = True
        
        Dim cell2 As Range
        For Each cell2 In col.Rows
            If Not IsEmpty(cell2.Value) And Not IsNumeric(cell2.Value) Then
                isNumericCol = False
                Exit For
            End If
        Next cell2
        
        If isNumericCol Then
            col.HorizontalAlignment = xlRight
        End If
    Next col
    
    ' Apply alternating row colors for better readability
    Dim lastRow As Long
    lastRow = ActiveSheet.UsedRange.Rows.Count
    Dim i As Long
    
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Turn screen updating back on
    Application.ScreenUpdating = True
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub