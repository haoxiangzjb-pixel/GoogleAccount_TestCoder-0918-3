# Load CSV file and print summary statistics
# Read the CSV file (assuming it's named 'data.csv' in the working directory)
data <- read.csv("data.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Print additional information about the dataset
print("Dataset structure:")
str(data)

print("First few rows:")
head(data)