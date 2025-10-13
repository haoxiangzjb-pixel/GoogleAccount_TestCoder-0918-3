# R script for creating a scatter plot and saving it to a file with a random name

# Generate some random data
set.seed(42)  # For reproducible results
x <- rnorm(50)
y <- rnorm(50)

# Create the scatter plot
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis")

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Save the plot to the file
png(random_name)
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis")
dev.off()

cat("Plot saved to:", random_name, "\n")