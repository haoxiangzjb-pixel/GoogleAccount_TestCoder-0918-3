# 获取当前用户信息的PowerShell脚本
Write-Host "获取当前用户信息..."

# 获取当前用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取用户域（如果适用）
$userdomain = $env:USERDOMAIN
Write-Host "用户域: $userdomain"

# 获取用户主目录
$userprofile = $env:USERPROFILE
Write-Host "用户主目录: $userprofile"

# 获取当前用户的安全上下文信息
$currentPrincipal = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Host "用户SID: $($currentPrincipal.User.Value)"

# 获取用户组成员身份
$groups = $currentPrincipal.Groups | ForEach-Object {
    try {
        $_.Translate([System.Security.Principal.NTAccount]).Value
    } catch {
        $_.Value
    }
}
Write-Host "用户组:"
$groups | ForEach-Object { Write-Host "  $_" }

# 输出到控制台的信息也保存到变量中，便于后续使用
$userInfo = @{
    Username = $username
    UserDomain = $userdomain
    UserProfile = $userprofile
    SID = $currentPrincipal.User.Value
    Groups = $groups
}

# 显示完整用户信息
$userInfo