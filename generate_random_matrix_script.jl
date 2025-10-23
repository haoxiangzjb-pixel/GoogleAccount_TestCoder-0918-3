# Script to create a matrix transpose script with a random filename

using Random

# Function to generate a random string for the filename
function generate_random_filename()
    # Create a random string of 10 characters
    chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    random_string = join(rand(chars, 10))
    return "/workspace/matrix_transpose_" * random_string * ".jl"
end

# Generate random filename
random_filename = generate_random_filename()

# Matrix transpose code to save
matrix_transpose_code = """
# Julia script to create a matrix and perform transpose operation

# Create a sample matrix (3x3)
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("Transposed Matrix:")
display(transposed_matrix)
println()

# Alternative way to transpose using the ' operator
transposed_matrix_alt = matrix'

println("Transposed Matrix (using ' operator):")
display(transposed_matrix_alt)
println()

# Create another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("Second Matrix (2x4):")
display(matrix2)
println()

println("Transposed Second Matrix (4x2):")
display(transpose(matrix2))
println()
"""

# Write the code to the randomly named file
write(random_filename, matrix_transpose_code)

println("Matrix transpose script saved to: ", random_filename)
println("Script contents:")
println(matrix_transpose_code)