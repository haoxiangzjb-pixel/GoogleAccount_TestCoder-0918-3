#!/bin/bash

# 获取总内存、已用内存和可用内存（以MB为单位）
total_mem=$(free -m | awk 'NR==2{printf "%.2f", $2/1024}')
used_mem=$(free -m | awk 'NR==2{printf "%.2f", $3/1024}')
free_mem=$(free -m | awk 'NR==2{printf "%.2f", $4/1024}')

# 计算内存使用百分比
mem_percentage=$(free | awk 'NR==2{printf "%.2f", $3*100/$2}')

# 获取系统信息
hostname=$(hostname)
current_time=$(date '+%Y-%m-%d %H:%M:%S')

# 打印信息到终端
echo "=== Memory Usage Report ==="
echo "Hostname: $hostname"
echo "Date: $current_time"
echo "Total Memory: ${total_mem} GB"
echo "Used Memory: ${used_mem} GB"
echo "Free Memory: ${free_mem} GB"
echo "Memory Usage: ${mem_percentage}%"
echo "==========================="

# 将信息保存到一个随机命名的文件中
output_file="/tmp/memory_report_$(date +%s).txt"
{
    echo "=== Memory Usage Report ==="
    echo "Hostname: $hostname"
    echo "Date: $current_time"
    echo "Total Memory: ${total_mem} GB"
    echo "Used Memory: ${used_mem} GB"
    echo "Free Memory: ${free_mem} GB"
    echo "Memory Usage: ${mem_percentage}%"
    echo "==========================="
} > "$output_file"

echo "Report saved to: $output_file"
