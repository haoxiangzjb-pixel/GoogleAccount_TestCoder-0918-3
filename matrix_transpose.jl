# Create a matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix A:")
display(A)

# Perform transpose operation
A_transpose = transpose(A)
# Alternative syntax: A' also performs transpose
A_transpose_alt = A'

println("\nTransposed Matrix A^T:")
display(A_transpose)

# Verify they are the same
println("\nUsing ' operator:")
display(A_transpose_alt)

# Check if both methods give the same result
println("\nAre both transpose methods equal? ", A_transpose == A_transpose_alt)