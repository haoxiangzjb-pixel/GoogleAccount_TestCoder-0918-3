' Function to calculate the sum of cells in a given range
Function SumCells(rng As Range) As Double
    ' Declare a variable to hold the sum
    Dim total As Double
    ' Initialize the sum to zero
    total = 0
    
    ' Loop through each cell in the range
    Dim cell As Range
    For Each cell In rng
        ' Check if the cell contains a number
        If IsNumeric(cell.Value) Then
            ' Add the cell's value to the total
            total = total + cell.Value
        End If
    Next cell
    
    ' Return the calculated sum
    SumCells = total
End Function