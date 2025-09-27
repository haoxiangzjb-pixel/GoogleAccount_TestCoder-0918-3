# array_ops_789.jl
# This script demonstrates basic array operations in Julia.

# Define an example array
numbers = [10, 20, 30, 40, 50]

# Calculate the sum
total_sum = sum(numbers)
println("The sum of the array is: ", total_sum)

# Calculate the mean
average = mean(numbers)
println("The mean of the array is: ", average)

# Calculate the length
len = length(numbers)
println("The length of the array is: ", len)

# Find the maximum value
max_val = maximum(numbers)
println("The maximum value in the array is: ", max_val)

# Find the minimum value
min_val = minimum(numbers)
println("The minimum value in the array is: ", min_val)
