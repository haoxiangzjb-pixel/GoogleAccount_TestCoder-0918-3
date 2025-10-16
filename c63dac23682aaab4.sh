#!/bin/bash

# Function to create a timestamped backup
backup_directory() {
    # Check if source directory is provided
    if [ -z "$1" ]; then
        echo "Usage: $0 <source_directory> [destination_directory]"
        echo "Example: $0 /home/user/documents /backups"
        exit 1
    fi

    SOURCE_DIR="$1"
    
    # Use provided destination or default to current directory
    DEST_DIR="${2:-.}"
    
    # Validate source directory exists
    if [ ! -d "$SOURCE_DIR" ]; then
        echo "Error: Source directory '$SOURCE_DIR' does not exist."
        exit 1
    fi
    
    # Create timestamp in YYYY-MM-DD_HH-MM-SS format
    TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
    
    # Create destination directory with timestamp
    BACKUP_DIR="$DEST_DIR/backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"
    
    echo "Creating backup of '$SOURCE_DIR' to '$BACKUP_DIR'..."
    
    # Create the backup directory
    mkdir -p "$BACKUP_DIR"
    
    # Copy the contents of source to destination
    cp -r "$SOURCE_DIR"/* "$BACKUP_DIR/" 2>/dev/null
    cp -r "$SOURCE_DIR"/.??* "$BACKUP_DIR/" 2>/dev/null  # This copies hidden files/directories
    
    echo "Backup completed successfully: $BACKUP_DIR"
}

# Call the function with all passed arguments
backup_directory "$@"