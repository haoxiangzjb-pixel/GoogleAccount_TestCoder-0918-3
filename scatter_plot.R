# Script to create a scatter plot and save it to a random filename

# Load required libraries (base R graphics are used, no extra libraries needed)

# Generate some random data for the plot
set.seed(Sys.time()) # Use current time for seed to add randomness
n_points <- 100
x_data <- rnorm(n_points)
y_data <- rnorm(n_points)

# Create the scatter plot
plot(x_data, y_data, main="Random Scatter Plot", xlab="X Values", ylab="Y Values")

# Generate a random filename
random_filename <- paste0("scatter_plot_", round(runif(1, 1000, 9999)), ".png")

# Save the plot to the file
png(filename = random_filename, width = 800, height = 600)
plot(x_data, y_data, main="Random Scatter Plot", xlab="X Values", ylab="Y Values")
dev.off()

cat("Scatter plot saved to:", random_filename, "\n")