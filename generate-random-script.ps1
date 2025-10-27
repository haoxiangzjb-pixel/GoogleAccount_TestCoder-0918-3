# PowerShell脚本：生成随机命名的.ps1文件，用于获取当前用户信息

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# 定义获取用户信息的脚本内容
$userInfoScript = @'
# 获取当前用户信息
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "当前用户信息："
Write-Host "用户名: $($currentUser.Name)"
Write-Host "用户类型: $($currentUser.UserType)"
Write-Host "是否为管理员: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"
Write-Host "用户SID: $($currentUser.User.Value)"

# 获取更多用户详细信息
$envUserInfo = @{
    "用户名" = $env:USERNAME
    "用户域名" = $env:USERDOMAIN
    "用户配置文件路径" = $env:USERPROFILE
    "计算机名" = $env:COMPUTERNAME
    "用户语言环境" = $env:USERLANGUAGE
}

Write-Host "`n环境变量中的用户信息："
$envUserInfo | Format-List

# 将信息保存到文件
$outputPath = "current-user-info-$(Get-Date -Format 'yyyyMMdd-HHmmss').txt"
$UserInfoReport = @"
当前用户信息报告
=================
用户名: $($currentUser.Name)
用户类型: $($currentUser.UserType)
是否为管理员: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))
用户SID: $($currentUser.User.Value)

环境变量信息:
用户名: $($env:USERNAME)
用户域名: $($env:USERDOMAIN)
用户配置文件路径: $($env:USERPROFILE)
计算机名: $($env:COMPUTERNAME)
用户语言环境: $($env:USERLANGUAGE)

生成时间: $(Get-Date)
"@ 

$UserInfoReport | Out-File -FilePath $outputPath -Encoding UTF8
Write-Host "用户信息已保存到: $outputPath"
'@

# 将脚本内容写入随机命名的.ps1文件
$userInfoScript | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "已创建随机命名的PowerShell脚本: $randomFileName"
Write-Host "脚本路径: $(Get-Location)\\$randomFileName"