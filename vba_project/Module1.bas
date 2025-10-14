Attribute VB_Name = "Module1"
Option Explicit

' Функция для вычисления суммы ячеек в заданном диапазоне
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    total = 0
    
    ' Перебираем каждую ячейку в диапазоне
    For Each cell In rng
        ' Проверяем, является ли значение в ячейке числом
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    ' Возвращаем сумму
    SumCells = total
End Function