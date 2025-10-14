#!/bin/bash

# Script to create a backup of a specified file with a random name

if [ $# -ne 1 ]; then
  echo "Usage: $0 <file_to_backup>"
  exit 1
fi

file_to_backup="$1"

if [ ! -f "$file_to_backup" ]; then
  echo "Error: File '$file_to_backup' does not exist."
  exit 1
fi

# Generate a random filename for the backup
random_name=$(openssl rand -hex 8)
backup_file_path="/workspace/${random_name}_backup"

# Copy the original file to the backup location
cp "$file_to_backup" "$backup_file_path"

if [ $? -eq 0 ]; then
  echo "Backup created successfully: $backup_file_path"
else
  echo "Error creating backup."
  exit 1
fi