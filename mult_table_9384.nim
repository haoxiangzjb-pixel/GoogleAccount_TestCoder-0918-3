# Процедура для вывода таблицы умножения

proc printMultiplicationTable(size: int = 10) =
  # Вывод заголовка таблицы
  stdout.write("   ")
  for j in 1..size:
    stdout.write(j, " ")
  stdout.write("\n")

  # Вывод горизонтальной линии
  stdout.write("   ")
  for j in 1..size:
    stdout.write("--")
  stdout.write("\n")

  # Вывод строк таблицы
  for i in 1..size:
    stdout.write(i, "|")
    for j in 1..size:
      stdout.write(i * j, " ")
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)