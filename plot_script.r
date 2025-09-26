# R script to create a bar plot and save it
# Note: This script is saved as 'plot_script.r' instead of a random name for clarity in this environment.

# Define data
categories <- c('A', 'B', 'C', 'D')
values <- c(5, 10, 15, 20)

# Create the bar plot
barplot(values, 
        names.arg = categories,
        main = "Simple Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")

# Save the plot as a PDF file
pdf("bar_plot_output.pdf")
barplot(values, 
        names.arg = categories,
        main = "Simple Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")
dev.off() # Close the PDF device