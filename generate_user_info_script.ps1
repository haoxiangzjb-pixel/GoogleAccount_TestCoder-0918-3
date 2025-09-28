# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$userInfo = "当前用户: $env:USERNAME`n计算机名: $env:COMPUTERNAME`n用户域: $env:USERDOMAIN`n时间戳: $(Get-Date)"

# 生成一个随机的文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".txt"

# 将用户信息保存到随机命名的文件中
$userInfo | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName"