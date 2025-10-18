# Create a sample matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix A:")
display(A)

# Perform transpose operation
A_transpose = transpose(A)
# Alternative syntax: A'

println("\nTransposed matrix A':")
display(A_transpose)

# You can also use built-in transpose function directly
B = [1 2; 3 4; 5 6]
println("\nAnother example with matrix B:")
display(B)

println("\nTransposed matrix B':")
display(transpose(B))