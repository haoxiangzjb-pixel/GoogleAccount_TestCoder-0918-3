# R script to create a bar plot and save it

# Define data
categories <- c('A', 'B', 'C', 'D')
values <- c(10, 15, 8, 12)

# Create the bar plot
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")

# Save the plot as a PDF
pdf("barplot_output.pdf")
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")
dev.off() # Close the PDF device

cat("Bar plot saved as barplot_output.pdf\n")