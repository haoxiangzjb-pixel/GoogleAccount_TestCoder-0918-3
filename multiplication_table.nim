# Процедура для вывода таблицы умножения до n x n
proc printMultiplicationTable(n: int) =
  # Вывод заголовка
  stdout.write("    ")
  for j in 1..n:
    stdout.write(j, " ")
  stdout.write("\n")

  # Вывод разделителя
  stdout.write("   ")
  for j in 1..n:
    stdout.write("---")
  stdout.write("\n")

  # Вывод строк таблицы
  for i in 1..n:
    stdout.write(i, " | ")
    for j in 1..n:
      stdout.write((i * j), " ")
    stdout.write("\n")

# Вызов процедуры для таблицы 10x10
printMultiplicationTable(10)