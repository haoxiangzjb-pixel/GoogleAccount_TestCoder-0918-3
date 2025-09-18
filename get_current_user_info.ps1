# PowerShell脚本：获取当前用户信息
# 创建时间：$(Get-Date)

# 获取当前用户信息
Write-Host "========== 当前用户信息 ==========" -ForegroundColor Green

# 获取当前用户名
$currentUser = $env:USERNAME
if (-not $currentUser) {
    $currentUser = $env:USER
}
Write-Host "用户名: $currentUser"

# 获取当前用户的完整标识
try {
    $currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
    Write-Host "完整标识: $($currentPrincipal.Identity.Name)"
    
    # 检查是否为管理员
    $isAdmin = $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    Write-Host "是否为管理员: $isAdmin"
} catch {
    Write-Host "无法获取Windows用户标识信息"
}

# 获取用户主目录
$userProfile = $env:USERPROFILE
if (-not $userProfile) {
    $userProfile = $env:HOME
}
Write-Host "用户主目录: $userProfile"

# 获取计算机名称
$computerName = $env:COMPUTERNAME
if (-not $computerName) {
    $computerName = hostname
}
Write-Host "计算机名称: $computerName"

# 获取操作系统信息
if ($IsLinux -or $IsMacOS) {
    try {
        $osInfo = uname -a
        Write-Host "操作系统信息: $osInfo"
    } catch {
        Write-Host "无法获取操作系统信息"
    }
} else {
    try {
        $osInfo = Get-CimInstance -ClassName Win32_OperatingSystem | Select-Object Caption, Version, LastBootUpTime
        Write-Host "操作系统: $($osInfo.Caption)"
        Write-Host "系统版本: $($osInfo.Version)"
        Write-Host "最后启动时间: $($osInfo.LastBootUpTime)"
    } catch {
        Write-Host "无法获取操作系统详细信息"
    }
}

# 获取当前进程的用户信息
try {
    $currentProcess = Get-Process -Id $PID
    $owner = $currentProcess | Get-CimInstance -Property ProcessId, Name, CommandLine
    Write-Host "当前进程: $($currentProcess.ProcessName) (PID: $PID)"
} catch {
    Write-Host "无法获取当前进程信息"
}

Write-Host "==================================" -ForegroundColor Green