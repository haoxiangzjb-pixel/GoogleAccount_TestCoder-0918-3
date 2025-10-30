# Create a multidimensional array in Julia
using Random
using Serialization

# Create a smaller 3D array (2x3x2) for faster execution
array_3d = rand(1:100, 2, 3, 2)

# Generate a random filename
random_name = "array_" * string(rand(UInt64)) * ".dat"

# Save the array to the file using built-in Serialization
serialize(random_name, array_3d)

println("Created 3D array and saved to file: ", random_name)
println("Array dimensions: ", size(array_3d))
println("Array content:")
display(array_3d)