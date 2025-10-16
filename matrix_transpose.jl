# Julia script to create a matrix and perform transpose operation

# Create a sample matrix (3x3)
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("Transposed matrix:")
display(transposed_matrix)
println()

# Alternative syntax for transpose
transposed_matrix_alt = matrix'  # Using the prime operator

println("Transposed matrix using prime operator:")
display(transposed_matrix_alt)
println()

# Create another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("Original non-square matrix:")
display(matrix2)
println()

println("Transposed non-square matrix:")
display(transpose(matrix2))
println()