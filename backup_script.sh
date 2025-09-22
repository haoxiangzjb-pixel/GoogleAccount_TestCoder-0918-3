#!/bin/bash

# Check if source directory is provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <source_directory> [destination_directory]"
    echo "Example: $0 /home/user/documents /backups"
    exit 1
fi

# Get source directory from first argument
SOURCE_DIR="$1"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

# Set destination directory (default to current directory if not provided)
DEST_DIR="${2:-.}"

# Check if destination directory exists
if [ ! -d "$DEST_DIR" ]; then
    echo "Error: Destination directory '$DEST_DIR' does not exist."
    exit 1
fi

# Create timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create backup directory name
BACKUP_NAME="backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"
BACKUP_PATH="$DEST_DIR/$BACKUP_NAME"

# Create the backup directory
mkdir -p "$BACKUP_PATH"

# Perform the backup using rsync
echo "Backing up '$SOURCE_DIR' to '$BACKUP_PATH'..."
rsync -av "$SOURCE_DIR/" "$BACKUP_PATH/"

# Check if backup was successful
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_PATH"
else
    echo "Error: Backup failed!"
    exit 1
fi