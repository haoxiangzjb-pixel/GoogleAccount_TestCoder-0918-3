' VBA Function to calculate sum of cells
Function CalculateSum(rng As Range) As Double
    ' This function takes a range and returns the sum of its values
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    CalculateSum = total
End Function

' Alternative function using Excel's built-in SUM function
Function SumCells(rng As Range) As Double
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function