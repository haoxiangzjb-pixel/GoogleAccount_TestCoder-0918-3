#!/bin/bash

# Function to backup a directory to a timestamped folder
backup_directory() {
    # Check if source directory is provided
    if [ $# -ne 2 ]; then
        echo "Usage: $0 <source_directory> <destination_directory>"
        exit 1
    fi

    SOURCE_DIR="$1"
    DEST_DIR="$2"

    # Check if source directory exists
    if [ ! -d "$SOURCE_DIR" ]; then
        echo "Error: Source directory '$SOURCE_DIR' does not exist."
        exit 1
    fi

    # Create destination directory if it doesn't exist
    mkdir -p "$DEST_DIR"

    # Generate timestamp for the backup folder
    TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
    BACKUP_NAME="backup_$TIMESTAMP"
    BACKUP_PATH="$DEST_DIR/$BACKUP_NAME"

    # Create the backup directory
    mkdir -p "$BACKUP_PATH"

    # Perform the backup using rsync for efficiency
    echo "Backing up '$SOURCE_DIR' to '$BACKUP_PATH'..."
    rsync -av --exclude='*.tmp' --exclude='*.log' "$SOURCE_DIR/" "$BACKUP_PATH/"

    # Check if backup was successful
    if [ $? -eq 0 ]; then
        echo "Backup completed successfully: $BACKUP_PATH"
    else
        echo "Backup failed!"
        exit 1
    fi
}

# Call the function with provided arguments
backup_directory "$1" "$2"