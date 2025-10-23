# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  # Выводим заголовок с номерами столбцов
  stdout.write "   |"
  for j in 1..10:
    stdout.write align($j, 4)
  stdout.write "\n"
  
  # Выводим разделительную линию
  stdout.write "---+"
  for j in 1..10:
    stdout.write "----"
  stdout.write "\n"
  
  # Выводим строки таблицы умножения
  for i in 1..10:
    stdout.write align($i, 3) & "|"
    for j in 1..10:
      stdout.write align($(i * j), 4)
    stdout.write "\n"

# Вызов процедуры
printMultiplicationTable()