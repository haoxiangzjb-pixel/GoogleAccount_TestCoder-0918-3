' Функция для вычисления суммы ячеек в заданном диапазоне
Function SumCells(rng As Range) As Double
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function