#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "----------------------------"
cat /proc/meminfo
echo ""
echo "Memory Usage Percentage:"
echo "------------------------"
# Calculate and display memory usage percentage
total_mem=$(free | grep Mem | awk '{print $2}')
used_mem=$(free | grep Mem | awk '{print $3}')
if [ $total_mem -gt 0 ]; then
    percentage=$((used_mem * 100 / total_mem))
    echo "Memory Usage: $percentage%"
else
    echo "Unable to calculate memory usage percentage"
fi