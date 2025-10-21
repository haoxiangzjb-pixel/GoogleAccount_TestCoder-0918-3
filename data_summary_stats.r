# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Structure of the data:")
str(data)

print("Dimensions of the data:")
print(dim(data))

# If you want to see the first few rows
print("First 6 rows:")
print(head(data))