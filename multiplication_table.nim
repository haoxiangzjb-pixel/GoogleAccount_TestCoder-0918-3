import strutils

# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  echo "Таблица умножения:"
  echo ""
  
  # Заголовки столбцов
  stdout.write "   |"
  for j in 1..10:
    stdout.write(j.intToStr().align(4))
  echo ""
  
  # Разделитель
  stdout.write "---+"
  for j in 1..10:
    stdout.write "----"
  echo ""
  
  # Таблица
  for i in 1..10:
    stdout.write(i.intToStr().align(3))
    stdout.write "|"
    for j in 1..10:
      stdout.write((i * j).intToStr().align(4))
    echo ""

# Вызов процедуры
printMultiplicationTable()