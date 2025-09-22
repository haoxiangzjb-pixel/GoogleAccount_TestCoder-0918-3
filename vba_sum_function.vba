Sub CalculateSum()
    Dim rng As Range
    Dim sumResult As Double
    
    ' Предположим, мы суммируем значения в диапазоне A1:A10
    Set rng = Range("A1:A10")
    
    sumResult = Application.WorksheetFunction.Sum(rng)
    
    ' Выводим результат в ячейку C1
    Range("C1").Value = "Сумма: " & sumResult
    
    MsgBox "Сумма значений в диапазоне A1:A10 равна: " & sumResult
End Sub