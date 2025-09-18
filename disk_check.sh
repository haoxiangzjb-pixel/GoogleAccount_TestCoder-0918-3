#!/bin/bash

# Disk usage alert script
# Checks if disk usage exceeds 80% and sends an alert

# Get the disk usage percentage (using / as the root filesystem)
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage exceeds 80%
if [ "$USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage is at ${USAGE}% which exceeds the 80% threshold!"
    # Here you could add code to send an email or other notification
    # For now we'll just output to stderr
    echo "Alert: Disk usage high (${USAGE}%)" >&2
    exit 1
else
    echo "Disk usage is at ${USAGE}%, which is within acceptable limits."
    exit 0
fi