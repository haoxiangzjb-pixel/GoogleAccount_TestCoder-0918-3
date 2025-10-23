#!/bin/bash

# Script to create a backup of a file
# Usage: ./backup_script.sh <source_file> [backup_name]

SOURCE_FILE="$1"
BACKUP_NAME="${2:-${SOURCE_FILE}.backup}"

if [ -z "$SOURCE_FILE" ]; then
    echo "Error: No source file provided"
    echo "Usage: $0 <source_file> [backup_name]"
    exit 1
fi

if [ ! -f "$SOURCE_FILE" ]; then
    echo "Error: Source file '$SOURCE_FILE' does not exist"
    exit 1
fi

cp "$SOURCE_FILE" "$BACKUP_NAME"
echo "Backup created: $BACKUP_NAME"