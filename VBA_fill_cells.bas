Sub FillCellsUsingLoop()
    ' Declare variables
    Dim i As Integer
    Dim j As Integer
    
    ' Fill a range of cells using nested loops
    ' Fill rows 1 to 10, columns A to E
    For i = 1 To 10
        For j = 1 To 5
            ' Fill cells with a pattern: "Row-Col" format
            Cells(i, j).Value = "R" & i & "C" & j
        Next j
    Next i
    
    ' Alternative example: Fill a single column with numbers
    For i = 1 To 20
        Cells(i, 6).Value = "Item " & i
    Next i
    
    ' Another example: Fill diagonal cells
    For i = 1 To 15
        Cells(i, i + 6).Value = "Diagonal " & i
    Next i
    
    MsgBox "Cells have been filled using loops!", vbInformation
End Sub

' Additional example with more complex loop operations
Sub ComplexLoopFill()
    Dim row As Integer
    Dim col As Integer
    
    ' Fill a multiplication table in the range H1:P9
    For row = 1 To 9
        For col = 8 To 16  ' Columns H to P
            If row = 1 Then
                ' Header row
                Cells(row, col).Value = "Col " & (col - 7)
            ElseIf col = 8 Then
                ' First column
                Cells(row, col).Value = "Row " & row
            Else
                ' Fill with multiplication result
                Cells(row, col).Value = (row - 1) * (col - 7)
            End If
        Next col
    Next row
    
    MsgBox "Complex loop fill completed!", vbInformation
End Sub