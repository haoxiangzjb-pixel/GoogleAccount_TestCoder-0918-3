# Load data from a CSV file
# Assumes the file 'data.csv' exists in the working directory
data <- read.csv("data.csv")

# Print summary statistics for each column
print(summary(data))