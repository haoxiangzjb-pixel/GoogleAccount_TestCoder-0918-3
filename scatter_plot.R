# Script to generate a scatter plot and save it to a file with a random name

# Load required library (ggplot2 is preferred, but base R is sufficient here)
# library(ggplot2) # Uncomment if you want to use ggplot2

# Generate some random data
set.seed(42) # For reproducible results during testing
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5) # y is roughly a linear function of x plus some noise
data <- data.frame(x = x, y = y)

# Create the scatter plot using base R
p <- plot(data$x, data$y, main = "Scatter Plot of Random Data", xlab = "X-axis", ylab = "Y-axis")

# Generate a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
filename <- paste0("/workspace/plot_", random_string, ".png")

# Save the plot to the file
png(filename, width = 800, height = 600) # Specify dimensions
plot(data$x, data$y, main = "Scatter Plot of Random Data", xlab = "X-axis", ylab = "Y-axis")
dev.off() # Close the graphics device

cat("Scatter plot saved to:", filename, "\n")