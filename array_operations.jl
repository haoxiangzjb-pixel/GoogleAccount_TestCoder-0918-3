# array_operations.jl
# This script performs basic array operations like sum and mean.

# Define an example array
arr = [1, 2, 3, 4, 5]

# Calculate the sum of the array
arr_sum = sum(arr)
println("Sum of the array: ", arr_sum)

# Calculate the mean of the array
arr_mean = mean(arr)
println("Mean of the array: ", arr_mean)

# Define another array with different values
arr2 = [10.0, 20.5, 30.2, 40.8, 50.0]

# Calculate the sum of the second array
arr2_sum = sum(arr2)
println("Sum of the second array: ", arr2_sum)

# Calculate the mean of the second array
arr2_mean = mean(arr2)
println("Mean of the second array: ", arr2_mean)