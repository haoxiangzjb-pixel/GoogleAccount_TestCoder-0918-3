#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <source_directory> [destination_directory]"
  exit 1
fi

SOURCE_DIR="$1"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source directory $SOURCE_DIR does not exist."
  exit 1
fi

# Set destination directory, default to /tmp/backups if not provided
DEST_DIR="${2:-/tmp/backups}"

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create backup directory name
BACKUP_DIR="$DEST_DIR/backup_$TIMESTAMP"

# Create the backup directory
mkdir -p "$BACKUP_DIR"

# Perform the copy using rsync for efficiency and robustness
echo "Backing up $SOURCE_DIR to $BACKUP_DIR..."
rsync -av --progress "$SOURCE_DIR/" "$BACKUP_DIR/"

echo "Backup completed successfully at $BACKUP_DIR"