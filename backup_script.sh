#!/bin/bash

# Function to create a backup of a file with a random name
backup_file() {
    local source_file="$1"
    
    # Check if source file is provided
    if [[ -z "$source_file" ]]; then
        echo "Usage: $0 <file_to_backup>"
        exit 1
    fi
    
    # Check if source file exists
    if [[ ! -f "$source_file" ]]; then
        echo "Error: File '$source_file' does not exist."
        exit 1
    fi
    
    # Generate a random filename for the backup
    # Using random string and timestamp to ensure uniqueness
    local random_name="backup_$(date +%s)_$$"
    local backup_file="${random_name}.$(basename "$source_file")"
    
    # Create the backup
    cp "$source_file" "$backup_file"
    
    if [[ $? -eq 0 ]]; then
        echo "Backup created successfully: $backup_file"
    else
        echo "Error: Failed to create backup."
        exit 1
    fi
}

# Call the function with the provided argument
backup_file "$1"