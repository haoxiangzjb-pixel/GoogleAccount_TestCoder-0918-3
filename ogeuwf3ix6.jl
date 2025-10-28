# Basic Array Operations in Julia

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value in array: ", array_max)

array_min = minimum(arr)
println("Minimum value in array: ", array_min)

# Create another array to demonstrate more operations
arr2 = [2.5, 3.7, 1.2, 8.9, 5.1]

println("
Second array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Perform element-wise operations
println("
Element-wise square of first array: ", arr .^ 2)
println("Element-wise addition of arrays (truncated to shorter length): ", arr[1:length(arr2)] .+ arr2)
