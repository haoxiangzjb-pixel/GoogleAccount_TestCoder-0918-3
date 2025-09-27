# R script to create a bar plot and save it

# Sample data
categories <- c("A", "B", "C", "D")
values <- c(10, 15, 8, 12)

# Create the bar plot
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")

# Save the plot to a file
# You can change the format by changing the file extension (e.g., .png, .tiff)
dev.copy(png, file = "my_bar_chart.png")
dev.off()

cat("Bar plot created and saved as 'my_bar_chart.png'\n")