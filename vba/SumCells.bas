Attribute VB_Name = "SumCells"
' Function to calculate the sum of cells in a given range
Function SumCells(rng As Range) As Double
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function