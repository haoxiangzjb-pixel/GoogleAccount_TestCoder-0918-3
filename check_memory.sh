#!/bin/bash

# Script to check system memory usage and save it to a file

# Get memory usage information using the 'free' command and save it to a variable
memory_info=$(free -h)

# Generate a random filename with a .sh extension
random_filename=$(mktemp --suffix=.sh)

# Write the memory information to the randomly named file
echo "$memory_info" > "$random_filename"

# Print the name of the file where the information was saved
echo "Memory usage information saved to: $random_filename"

# Optionally, print the content of the file to the terminal
echo "Content of the file:"
cat "$random_filename"
