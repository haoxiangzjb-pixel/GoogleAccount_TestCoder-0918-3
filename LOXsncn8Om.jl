# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate product of array elements
function calculate_product(arr)
    return prod(arr)
end

# Function to find maximum value in array
function find_maximum(arr)
    return maximum(arr)
end

# Function to find minimum value in array
function find_minimum(arr)
    return minimum(arr)
end

# Example usage
println("Basic Array Operations in Julia")
println("="^30)

# Create a sample array
sample_array = [10, 5, 8, 20, 3, 15, 7]

println("Sample array: ", sample_array)
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Product: ", calculate_product(sample_array))
println("Maximum: ", find_maximum(sample_array))
println("Minimum: ", find_minimum(sample_array))

# Create another array with random values
using Random
random_array = rand(1:100, 10)  # 10 random integers between 1 and 100
println("\nRandom array: ", random_array)
println("Sum: ", calculate_sum(random_array))
println("Mean: ", calculate_mean(random_array))
println("Maximum: ", find_maximum(random_array))
println("Minimum: ", find_minimum(random_array))