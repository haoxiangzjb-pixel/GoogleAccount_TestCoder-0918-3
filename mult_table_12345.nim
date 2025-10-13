proc printMultiplicationTable() =
  for i in 1..9:
    for j in 1..9:
      stdout.write align((i * j).int, 4)
    stdout.write "\n"

printMultiplicationTable()