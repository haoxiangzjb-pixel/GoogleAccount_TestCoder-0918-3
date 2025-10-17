# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current working directory)
# Replace 'your_file.csv' with the actual filename
data <- read.csv("your_file.csv")

# Print the structure of the data
print("Data Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary(data)

# Print the first few rows of the data
print("First 6 rows:")
head(data)