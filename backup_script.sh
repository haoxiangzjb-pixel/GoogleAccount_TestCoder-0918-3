#!/bin/bash

# Check if source directory is provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <source_directory>"
    echo "Please provide the directory you want to backup."
    exit 1
fi

# Get the source directory from the first argument
SOURCE_DIR="$1"

# Check if the source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Create a timestamp for the backup folder
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Define the backup directory name
BACKUP_DIR="backup_$TIMESTAMP"

# Create the backup directory
mkdir -p "$BACKUP_DIR"

# Copy all contents of the source directory to the backup directory
echo "Backing up '$SOURCE_DIR' to '$BACKUP_DIR'..."
cp -r "$SOURCE_DIR"/* "$BACKUP_DIR"/

# Check if the copy was successful
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup location: $(pwd)/$BACKUP_DIR"
else
    echo "Error: Backup failed."
    exit 1
fi