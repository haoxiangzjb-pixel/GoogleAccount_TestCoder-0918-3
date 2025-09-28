#!/bin/bash

# 生成一个随机文件名，格式为 memory_report_YYYYMMDD_HHMMSS.txt
timestamp=$(date +"%Y%m%d_%H%M%S")
random_number=$RANDOM
report_file="/tmp/memory_report_${timestamp}_${random_number}.txt"

# 获取内存使用情况并保存到报告文件
free -h > "$report_file"

# 显示报告文件名
echo "Memory usage report saved to: $report_file"

# 可选：显示报告内容
echo "Report content:"
cat "$report_file"