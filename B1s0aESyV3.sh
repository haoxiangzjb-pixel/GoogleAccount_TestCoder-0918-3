#!/bin/bash

# Disk usage alert script
# Checks if disk usage exceeds 80% and alerts if it does

# Get disk usage percentage for the root partition
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is a valid number
if ! [[ "$USAGE" =~ ^[0-9]+$ ]]; then
    echo "Error: Could not determine disk usage"
    exit 1
fi

# Check if usage is greater than 80%
if [ "$USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage is at ${USAGE}% which exceeds 80%!"
    # Additional actions can be added here (e.g., sending email, logging)
    exit 1
else
    echo "Disk usage is at ${USAGE}%. All good."
    exit 0
fi