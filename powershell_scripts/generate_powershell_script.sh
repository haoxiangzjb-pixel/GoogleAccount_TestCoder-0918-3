#!/bin/bash

# 定义PowerShell脚本内容
powershell_script_content='
# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户名
\$currentUser = \$env:USERNAME
if (-not \$currentUser) {
    \$currentUser = (Get-CimInstance -ClassName Win32_ComputerSystem).UserName
}

# 获取当前计算机名
\$computerName = \$env:COMPUTERNAME

# 创建一个包含用户信息的哈希表
\$userInfo = @{
    User = \$currentUser
    Computer = \$computerName
    Timestamp = Get-Date
}

# 生成一个随机的.ps1文件名
\$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# 将用户信息导出为PowerShell数据文件 (psd1) 或者 再次保存为.ps1
# 这里为了符合要求，保存为.ps1，内容是变量赋值
\$scriptContent = "`$userInfo = " + (ConvertTo-Json \$userInfo)

# 写入文件
Set-Content -Path \$randomFileName -Value \$scriptContent

Write-Host "当前用户信息已保存到: \$randomFileName"
Write-Output \$userInfo
'

# 将PowerShell脚本内容写入一个随机命名的.ps1文件
# 生成一个随机数用于文件名
random_num=$(( RANDOM % 10000 ))
ps1_filename="UserInfo_${random_num}.ps1"

echo "$powershell_script_content" > "/workspace/powershell_scripts/$ps1_filename"

echo "PowerShell脚本已创建：/workspace/powershell_scripts/$ps1_filename"
cat "/workspace/powershell_scripts/$ps1_filename"