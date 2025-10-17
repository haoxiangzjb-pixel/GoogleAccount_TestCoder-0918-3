#!/bin/bash

# Bash script to get list of processes and save to a file with random name

# Generate a random filename
random_name="processes_$(shuf -i 1-10000 -n 1).txt"
output_path="$PWD/$random_name"

# Get the list of processes and save to the file
ps aux > "$output_path"

echo "Process list saved to: $output_path"