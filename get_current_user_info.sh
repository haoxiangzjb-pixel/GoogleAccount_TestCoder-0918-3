#!/bin/bash

# Bash脚本：获取当前用户信息
# 创建时间：$(date)

echo "========== 当前用户信息 =========="

# 获取当前用户名
currentUser=$(whoami)
echo "用户名: $currentUser"

# 获取用户ID和组信息
userId=$(id -u)
groupId=$(id -g)
groups=$(id -G)
groupNames=$(id -nG)
echo "用户ID: $userId"
echo "主组ID: $groupId"
echo "所有组ID: $groups"
echo "所有组名称: $groupNames"

# 获取用户主目录
userProfile=$(echo $HOME)
echo "用户主目录: $userProfile"

# 获取计算机名称
computerName=$(hostname)
echo "计算机名称: $computerName"

# 获取操作系统信息
echo "操作系统信息: $(uname -a)"

# 获取系统版本信息
if [ -f /etc/os-release ]; then
    echo "系统版本信息:"
    cat /etc/os-release | grep PRETTY_NAME
fi

# 获取当前进程信息
echo "当前Shell: $SHELL"
echo "当前进程ID: $$"

echo "=================================="