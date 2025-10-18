# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate maximum value in array
function find_maximum(arr)
    return maximum(arr)
end

# Function to calculate minimum value in array
function find_minimum(arr)
    return minimum(arr)
end

# Function to calculate standard deviation
function calculate_std(arr)
    n = length(arr)
    mean_val = calculate_mean(arr)
    variance = sum((x - mean_val)^2 for x in arr) / n
    return sqrt(variance)
end

# Create a sample array for demonstration
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", sample_array)
println("Sum of array elements: ", calculate_sum(sample_array))
println("Mean of array elements: ", calculate_mean(sample_array))
println("Maximum value: ", find_maximum(sample_array))
println("Minimum value: ", find_minimum(sample_array))
println("Standard deviation: ", calculate_std(sample_array))

# Additional operations
println("\n--- Additional Array Operations ---")

# Create another array
arr1 = [1, 2, 3, 4, 5]
arr2 = [6, 7, 8, 9, 10]

println("Array 1: ", arr1)
println("Array 2: ", arr2)

# Element-wise addition
result_add = arr1 + arr2
println("Element-wise addition: ", result_add)

# Element-wise multiplication
result_mult = arr1 .* arr2
println("Element-wise multiplication: ", result_mult)

# Concatenate arrays
concatenated = vcat(arr1, arr2)
println("Concatenated array: ", concatenated)

# Create random array
random_array = rand(1:100, 10)  # 10 random integers between 1 and 100
println("Random array: ", random_array)
println("Sum of random array: ", calculate_sum(random_array))
println("Mean of random array: ", calculate_mean(random_array))