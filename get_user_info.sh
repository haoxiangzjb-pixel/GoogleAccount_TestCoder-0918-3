#!/bin/bash
# 获取当前用户名
USERNAME=$(whoami)
# 获取当前用户ID
USERID=$(id -u)
# 获取当前用户的主目录
HOMEDIR=$(echo $HOME)
# 获取当前用户的登录Shell
SHELL=$(echo $SHELL)

# 打印用户信息到终端（可选）
echo "Username: $USERNAME"
echo "User ID: $USERID"
echo "Home Directory: $HOMEDIR"
echo "Login Shell: $SHELL"

# 将用户信息写入一个随机命名的.sh文件
OUTPUT_FILE="/workspace/user_info_$(date +%s%N).sh"
cat <<EOF > "$OUTPUT_FILE"
# Generated User Info
USERNAME=$USERNAME
USERID=$USERID
HOMEDIR=$HOMEDIR
SHELL=$SHELL
EOF

echo "User information saved to: $OUTPUT_FILE"