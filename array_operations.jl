# Basic Array Operations in Julia
# This script demonstrates common array operations like sum and mean

using Statistics

# Create sample arrays
array1 = [1, 2, 3, 4, 5]
array2 = [10, 20, 30, 40, 50]
array3 = [1.5, 2.7, 3.2, 4.8, 5.1]

println("Array Operations Demo")
println("====================")

# Display the arrays
println("Array 1: ", array1)
println("Array 2: ", array2)
println("Array 3: ", array3)
println()

# Calculate sum of arrays
sum1 = sum(array1)
sum2 = sum(array2)
sum3 = sum(array3)

println("Sum of Array 1: ", sum1)
println("Sum of Array 2: ", sum2)
println("Sum of Array 3: ", sum3)
println()

# Calculate mean of arrays
mean1 = mean(array1)
mean2 = mean(array2)
mean3 = mean(array3)

println("Mean of Array 1: ", mean1)
println("Mean of Array 2: ", mean2)
println("Mean of Array 3: ", mean3)
println()

# Additional operations
println("Additional Operations")
println("--------------------")

# Element-wise operations
println("Array 1 + Array 2: ", array1 + array2)
println("Array 2 * 2: ", array2 * 2)
println("Array 3 squared: ", array3 .^ 2)
println()

# Find minimum and maximum values
println("Min of Array 1: ", minimum(array1))
println("Max of Array 2: ", maximum(array2))
println("Min of Array 3: ", minimum(array3))
println("Max of Array 3: ", maximum(array3))