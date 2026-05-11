#!/bin/bash

# 系统内存使用情况检查脚本

echo "========================================"
echo "       系统内存使用情况报告"
echo "========================================"
echo "生成时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

# 显示总体内存信息
echo "【总体内存信息】"
free -h
echo ""

# 显示详细信息
echo "【详细内存信息】"
cat /proc/meminfo | head -20
echo ""

# 计算内存使用率
echo "【内存使用率分析】"
total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
available=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
used=$((total - available))
usage_percent=$((used * 100 / total))

echo "总内存: $((total / 1024)) MB"
echo "已使用: $((used / 1024)) MB"
echo "可用内存: $((available / 1024)) MB"
echo "使用率: ${usage_percent}%"
echo ""

# 按进程显示内存占用前10名
echo "【内存占用最高的前10个进程】"
ps aux --sort=-%mem | head -11
echo ""

# 内存警告
if [ $usage_percent -gt 90 ]; then
    echo "⚠️  警告：内存使用率超过90%！"
elif [ $usage_percent -gt 80 ]; then
    echo "⚡ 注意：内存使用率超过80%，请密切关注。"
else
    echo "✓ 正常：内存使用率在安全范围内。"
fi

echo ""
echo "========================================"
