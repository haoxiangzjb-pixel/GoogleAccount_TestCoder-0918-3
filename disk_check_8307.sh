#!/bin/bash

# Script to check disk usage and alert if over 80%
# Get disk usage percentage (using / partition as an example)
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is over 80%
if [ "$USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage is at ${USAGE}% which is over 80%!"
    # You could add more actions here like sending an email or logging to a file
else
    echo "Disk usage is at ${USAGE}%. All good."
fi