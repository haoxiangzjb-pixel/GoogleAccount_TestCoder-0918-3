# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$userInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()

# 创建一个随机文件名
$randomFileName = "UserInfo_" + (New-Guid).ToString() + ".txt"

# 定义输出内容
$outputContent = @"
当前用户名: $($userInfo.Name)
用户主体名称 (UPN): $($userInfo.UserPrincipalName)
用户ID (SID): $($userInfo.User)
验证类型: $($userInfo.AuthenticationType)
是否为匿名用户: $($userInfo.IsAnonymous)
是否为Windows用户: $($userInfo.IsAuthenticated)
"@

# 将信息写入文件
$outputContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "当前用户信息已保存到文件: $randomFileName"
Get-Content $randomFileName