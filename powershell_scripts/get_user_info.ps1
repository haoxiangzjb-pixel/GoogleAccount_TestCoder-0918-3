# 获取当前用户信息的PowerShell脚本

# 获取当前用户的基本信息
$currentUser = Get-CurrentUserInfo

# 输出用户信息到控制台
Write-Host "当前用户信息:"
Write-Host "用户名: $($currentUser.Username)"
Write-Host "用户SID: $($currentUser.SID)"
Write-Host "用户组: $($currentUser.Groups -join ', ')"

# 将用户信息保存到文件
$outputPath = "user_info_output.txt"
$currentUser | Out-File -FilePath $outputPath
Write-Host "用户信息已保存到 $outputPath"