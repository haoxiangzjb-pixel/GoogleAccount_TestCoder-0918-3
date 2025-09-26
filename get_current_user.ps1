# PowerShell Script: 获取当前用户信息并保存到随机命名的文件

# 获取当前用户信息
$currentUserInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()

# 创建一个随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".txt"

# 将用户信息（如用户名和用户标识）写入文件
$UserInfoContent = "User Name: $($currentUserInfo.Name)`nUser SID: $($currentUserInfo.User)"
$UserInfoContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user info saved to $randomFileName"