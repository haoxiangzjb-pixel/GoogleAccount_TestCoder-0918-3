var table: string = ""
for i in 1..9:
  for j in 1..i:
    table.add($j & " * " & $i & " = " & $(i*j) & " ")
  table.add("\n")
echo table
