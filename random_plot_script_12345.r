# R script to create a bar plot and save it

# Define data
categories <- c("A", "B", "C", "D")
values <- c(3, 7, 5, 9)

# Create the plot
barplot(values, 
        names.arg = categories,
        main = "Simple Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")

# Save the plot as a PNG file
# Note: The file name 'bar_chart.png' is fixed here for demonstration.
# The script itself is saved with a random name by the agent.
png("bar_chart.png", width = 600, height = 400)
barplot(values, 
        names.arg = categories,
        main = "Simple Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")
dev.off()