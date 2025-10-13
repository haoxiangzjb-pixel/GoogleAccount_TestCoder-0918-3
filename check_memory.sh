#!/bin/bash

# 生成一个随机的文件名
random_filename=$(mktemp --suffix=.sh)

# 将内存使用情况检查命令写入随机命名的脚本文件
cat << 'EOF' > "$random_filename"
#!/bin/bash
echo "检查内存使用情况..."
free -h
EOF

# 使生成的脚本具有可执行权限
chmod +x "$random_filename"

echo "内存使用情况检查脚本已创建并保存到: $random_filename"
echo "脚本内容如下："
cat "$random_filename"
