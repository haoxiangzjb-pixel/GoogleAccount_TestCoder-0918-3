# R script to generate a bar plot
# This script is saved with a random name as requested.

# Load necessary library (not strictly needed for base barplot, but good practice)
# library(graphics) 

# Define the data
values <- c(1, 2, 5, 4)
categories <- c("A", "B", "C", "D")

# Create the bar plot and save it to a file
pdf(file='/workspace/r_plots/barplot.pdf')
barplot(values,
        main='Sample Bar Plot',
        xlab='Categories',
        ylab='Values',
        names.arg = categories) # Assign category names to the x-axis
dev.off()

cat("Bar plot saved to /workspace/r_plots/barplot.pdf\n")