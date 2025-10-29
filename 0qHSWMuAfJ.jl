# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate both sum and mean
function array_stats(arr)
    s = calculate_sum(arr)
    m = calculate_mean(arr)
    return s, m
end

# Example usage
println("Basic Array Operations in Julia")
println("="^30)

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate sum
array_sum = calculate_sum(sample_array)
println("Sum of array elements: ", array_sum)

# Calculate mean
array_mean = calculate_mean(sample_array)
println("Mean of array elements: ", array_mean)

# Calculate both using the combined function
sum_result, mean_result = array_stats(sample_array)
println("Using combined function - Sum: ", sum_result, ", Mean: ", mean_result)

# Test with another array
another_array = [2.5, 4.7, 1.3, 8.9, 5.1]
println("\nAnother array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))