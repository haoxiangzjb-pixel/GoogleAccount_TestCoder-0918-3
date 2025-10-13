#!/bin/bash

# 检查系统内存使用情况并保存到文件
echo "检查内存使用情况..."
free -h

# 将内存使用情况保存到一个带时间戳的文件名中，以确保唯一性
filename="memory_check_$(date +%s%N).log"
echo "将内存使用情况保存到 $filename"
free -h > "$filename"

echo "完成。"