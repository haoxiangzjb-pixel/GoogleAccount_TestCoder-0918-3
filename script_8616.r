# R Script to load a CSV file and print summary statistics

# Prompt user for CSV file path
file_path <- readline(prompt = "Enter the path to your CSV file: ")

# Load the CSV file
data <- read.csv(file_path)

# Print summary statistics
cat("\n=== Summary Statistics ===\n\n")
print(summary(data))

# Print structure of the data
cat("\n=== Data Structure ===\n\n")
str(data)

# Print first few rows
cat("\n=== First Few Rows ===\n\n")
print(head(data))

# Print dimensions
cat("\n=== Dimensions ===\n\n")
cat("Rows:", nrow(data), "\n")
cat("Columns:", ncol(data), "\n")
