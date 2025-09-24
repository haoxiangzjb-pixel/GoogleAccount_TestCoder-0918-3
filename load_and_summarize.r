# Load the 'mtcars' dataset as an example CSV
# In practice, replace 'mtcars.csv' with your actual file path
data <- read.csv("mtcars.csv")

# Print the first few rows of the data
print("First 6 rows:")
print(head(data))

# Print summary statistics for all numeric columns
print("Summary statistics:")
print(summary(data))

# Calculate and print the mean of the 'mpg' column
print(paste("Mean of mpg:", mean(data$mpg, na.rm = TRUE)))