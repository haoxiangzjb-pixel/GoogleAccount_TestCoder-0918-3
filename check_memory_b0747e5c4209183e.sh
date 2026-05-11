#!/bin/bash

# 系统内存使用情况检查脚本

echo "=========================================="
echo "       系统内存使用情况检查报告"
echo "=========================================="
echo "检查时间: $(date)"
echo ""

# 1. 显示总体内存信息
echo "【1】总体内存信息:"
free -h
echo ""

# 2. 从 /proc/meminfo 读取详细信息
echo "【2】详细内存信息 (/proc/meminfo):"
head -20 /proc/meminfo
echo ""

# 3. 计算内存使用率
echo "【3】内存使用率分析:"
total_mem=$(grep MemTotal /proc/meminfo | awk '{print $2}')
available_mem=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
used_mem=$((total_mem - available_mem))
usage_percent=$((used_mem * 100 / total_mem))

echo "总内存: $((total_mem / 1024)) MB"
echo "已使用: $((used_mem / 1024)) MB"
echo "可用内存: $((available_mem / 1024)) MB"
echo "使用率: ${usage_percent}%"
echo ""

# 4. 内存占用最高的进程
echo "【4】内存占用最高的前10个进程:"
ps aux --sort=-%mem | head -11
echo ""

# 5. 警告提示
echo "【5】状态评估:"
if [ $usage_percent -gt 90 ]; then
    echo "⚠️  警告：内存使用率超过90%，系统可能运行缓慢！"
elif [ $usage_percent -gt 80 ]; then
    echo "⚡ 注意：内存使用率超过80%，建议关注内存使用情况。"
else
    echo "✅ 正常：内存使用率在安全范围内。"
fi

echo ""
echo "=========================================="
echo "             检查完成"
echo "=========================================="
