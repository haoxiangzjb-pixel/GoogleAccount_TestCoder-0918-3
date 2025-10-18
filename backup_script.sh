#!/bin/bash

# Function to create a backup of a file with a random name
create_backup() {
    local source_file="$1"
    
    # Check if source file is provided
    if [[ -z "$source_file" ]]; then
        echo "Error: No source file specified."
        echo "Usage: $0 <source_file>"
        exit 1
    fi
    
    # Check if source file exists
    if [[ ! -f "$source_file" ]]; then
        echo "Error: Source file '$source_file' does not exist."
        exit 1
    fi
    
    # Generate a random name for the backup file
    local random_name=$(mktemp --dry-run --suffix="_backup")
    random_name=$(basename "$random_name")
    
    # Create the backup
    cp "$source_file" "$random_name"
    
    echo "Backup created: $random_name"
}

# Call the function with the provided argument
create_backup "$1"