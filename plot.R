# Script to create a scatter plot using base R and save it to a random filename

# Generate some random data
set.seed(42)  # For reproducibility within the script
n_points <- 100
x <- rnorm(n_points)
y <- rnorm(n_points)

# Generate a random filename
random_filename <- tempfile(pattern = "scatter_plot_", fileext = ".png")

# Open a PNG device
png(random_filename, width = 800, height = 600)

# Create the scatter plot using base plot function
plot(x, y, main = "Scatter Plot", xlab = "X-axis", ylab = "Y-axis")

# Close the PNG device
dev.off()

cat("Scatter plot saved to:", random_filename, "\n")