# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain

# 生成一个随机的文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".txt"

# 将用户信息保存到随机命名的文件中
$userInfo | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "当前用户信息已保存到文件: $randomFileName"