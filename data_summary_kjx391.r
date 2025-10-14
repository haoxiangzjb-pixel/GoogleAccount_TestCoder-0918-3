# R script to load a CSV file and print summary statistics

# Load the CSV file
# Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv('your_file.csv')

# Print the structure of the data frame
str(data)

# Print summary statistics for all columns
summary(data)