#!/bin/bash

# Script to create a backup of a file with a random name
# Usage: ./backup_script.sh <source_file>

if [ $# -ne 1 ]; then
    echo "Usage: $0 <source_file>"
    exit 1
fi

SOURCE_FILE="$1"

# Check if source file exists
if [ ! -f "$SOURCE_FILE" ]; then
    echo "Error: File '$SOURCE_FILE' does not exist."
    exit 1
fi

# Generate a random name for the backup
BACKUP_NAME=$(mktemp --suffix="_backup")
# Remove the temporary file and use its name for our backup
rm "$BACKUP_NAME"
# Add the original file extension to the backup name if it exists
EXTENSION="${SOURCE_FILE##*.}"
if [ "$EXTENSION" != "$SOURCE_FILE" ]; then
    BACKUP_NAME="${BACKUP_NAME}.${EXTENSION}"
else
    # If no extension, just use the random name
    BACKUP_NAME="${BACKUP_NAME#*/}"
fi

# Create the backup
cp "$SOURCE_FILE" "$BACKUP_NAME"

echo "Backup created: $SOURCE_FILE -> $BACKUP_NAME"