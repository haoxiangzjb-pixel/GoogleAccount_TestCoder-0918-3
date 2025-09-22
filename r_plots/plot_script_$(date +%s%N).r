# Generate some sample data
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# Create the bar plot
barplot(values, names.arg = categories, main = "Sample Bar Plot", xlab = "Categories", ylab = "Values", col = "steelblue")

# Save the plot to a file (optional, as the script itself is saved)
# png("my_plot.png")
# barplot(values, names.arg = categories, main = "Sample Bar Plot", xlab = "Categories", ylab = "Values", col = "steelblue")
# dev.off()