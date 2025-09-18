#!/bin/bash

# Check if a filename was provided as an argument
if [ $# -eq 0 ]; then
    echo "Usage: $0 <filename>"
    echo "Please provide the name of the file to backup."
    exit 1
fi

# Check if the provided file exists
if [ ! -f "$1" ]; then
    echo "Error: File '$1' not found."
    exit 1
fi

# Get the original filename and directory
original_file="$1"
filename=$(basename "$original_file")
dirname=$(dirname "$original_file")

# Generate a random string for the backup name
random_string=$(openssl rand -hex 8)

# Create the backup filename with random suffix
backup_filename="${filename}_backup_${random_string}"

# Create the full path for the backup file
backup_path="${dirname}/${backup_filename}"

# Copy the original file to the backup file
cp "$original_file" "$backup_path"

# Check if the copy was successful
if [ $? -eq 0 ]; then
    echo "Backup created successfully: $backup_path"
else
    echo "Error: Failed to create backup."
    exit 1
fi