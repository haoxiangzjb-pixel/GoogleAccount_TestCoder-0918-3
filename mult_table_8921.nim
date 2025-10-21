proc printMultiplicationTable(size: int = 10) =
  ## Prints a multiplication table of the given size
  # Print header row
  stdout.write("    ")
  for i in 1..size:
    stdout.write(i, " ")
  stdout.write("\n")
  
  # Print separator line
  stdout.write("    ")
  for i in 1..size:
    stdout.write("--")
  stdout.write("\n")
  
  # Print each row
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write(i * j, " ")
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)