#!/bin/bash

# Script to check system memory usage and save the report to a file

# Generate a random filename for the report
REPORT_FILE="memory_report_$(date +%s).txt"

# Get memory usage information using the 'free' command and save it to the report file
free -h > "$REPORT_FILE"

# Append additional memory details from /proc/meminfo
echo -e "\nDetailed Memory Info from /proc/meminfo:\n" >> "$REPORT_FILE"
cat /proc/meminfo >> "$REPORT_FILE"

# Inform the user where the report is saved
echo "Memory usage report saved to: $REPORT_FILE"

# Display a summary to the terminal
echo -e "\n--- Memory Summary ---"
cat "$REPORT_FILE" | head -n 4