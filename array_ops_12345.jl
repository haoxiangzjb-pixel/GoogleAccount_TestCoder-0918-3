# array_ops_12345.jl
# This script performs basic array operations.

# Define an example array
arr = [1, 2, 3, 4, 5]

# Calculate the sum
sum_result = sum(arr)
println("Sum of the array: ", sum_result)

# Calculate the mean
mean_result = sum(arr) / length(arr) # Manual mean calculation
println("Mean of the array (manual): ", mean_result)

# Using the built-in mean function (requires Statistics package)
using Statistics
mean_result_builtin = mean(arr)
println("Mean of the array (built-in): ", mean_result_builtin)
