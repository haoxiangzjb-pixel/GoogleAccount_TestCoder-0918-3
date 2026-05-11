# R Script: Load CSV and Print Summary Statistics

# Prompt user for CSV file path
file_path <- readline(prompt = "Enter the path to your CSV file: ")

# Check if file exists
if (!file.exists(file_path)) {
  stop("Error: The specified file does not exist.")
}

# Load the CSV file
data <- read.csv(file_path, stringsAsFactors = FALSE)

# Print header
cat("\n========================================\n")
cat("SUMMARY STATISTICS\n")
cat("========================================\n\n")

# Print basic info
cat("Dataset Dimensions:\n")
cat(paste("  Rows:", nrow(data), "\n"))
cat(paste("  Columns:", ncol(data), "\n\n"))

# Print column names
cat("Column Names:\n")
cat(paste(" ", paste(names(data), collapse = ", "), "\n\n"))

# Print summary statistics
cat("Summary Statistics:\n")
print(summary(data))

# Print structure
cat("\nData Structure:\n")
str(data)

# Print first few rows
cat("\nFirst 6 Rows:\n")
print(head(data))

# Print missing values summary
cat("\nMissing Values per Column:\n")
print(colSums(is.na(data)))

cat("\n========================================\n")
cat("End of Summary\n")
cat("========================================\n")
