# This is a Julia script to create a matrix, transpose it, and print the results.
# It should be run with Julia after installation.

# Create a sample 3x3 matrix
A = [1 2 3; 4 5 6; 7 8 9]

# Transpose the matrix
A_transposed = A'

# Print the original and transposed matrices
println("Original Matrix A:")
display(A)
println("\nTransposed Matrix A':")
display(A_transposed)

# Save the transposed matrix to a file (optional)
# You can uncomment the following lines to save to a file
# using DelimitedFiles
# writedlm("transposed_matrix.csv", A_transposed, ',')