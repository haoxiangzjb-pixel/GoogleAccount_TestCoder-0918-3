#!/usr/bin/env julia

# Basic Array Operations in Julia

println("Basic Array Operations in Julia")

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Additional operations
println("\nAdditional array operations:")
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))
println("Sorted array: ", sort(arr))

# Create another array with random values
println("\nWorking with a random array:")
random_arr = rand(1:100, 10)  # Array of 10 random integers between 1 and 100
println("Random array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))

# Function to calculate sum
function calculate_sum(array)
    total = 0
    for element in array
        total += element
    end
    return total
end

# Function to calculate mean
function calculate_mean(array)
    return calculate_sum(array) / length(array)
end

println("\nUsing custom functions:")
println("Custom sum function result: ", calculate_sum(arr))
println("Custom mean function result: ", calculate_mean(arr))
