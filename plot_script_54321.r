# R script to create a bar plot and save it

# Define data
categories <- c("A", "B", "C", "D")
values <- c(10, 15, 8, 12)

# Create the bar plot
barplot(values, 
        names.arg = categories,
        main = "Simple Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue")

# Save the plot as a PNG file
filename <- paste0("plot_", sample(10000:99999, 1), ".png")
png(filename, width = 600, height = 400)
barplot(values, 
        names.arg = categories,
        main = "Simple Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue")
dev.off()

cat("Plot saved as", filename, "\n")