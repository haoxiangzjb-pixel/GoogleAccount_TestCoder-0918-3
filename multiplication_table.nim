# Процедура для вывода таблицы умножения
import strutils # Импортируем модуль для работы со строками

proc printMultiplicationTable() =
  for i in 1..9:
    for j in 1..9:
      stdout.write ($ (i * j)).align(4) # Используем метод align у строки из модуля strutils
    echo() # Переход на новую строку после каждой строки таблицы

# Вызов процедуры
printMultiplicationTable()