
# 获取当前用户信息
# 注意：在非Windows系统上，Get-LocalUser 可能不可用
try {
    $currentUser = "root"
    Write-Output "Attempting to get info for user: $currentUser"
    $currentUserObject = Get-LocalUser -Name $currentUser -ErrorAction Stop

    # 格式化输出信息
    $output = @"
Current User: $currentUser
Full Name: $($currentUserObject.FullName)
Description: $($currentUserObject.Description)
Enabled: $($currentUserObject.Enabled)
Last Logon: $($currentUserObject.LastLogon)
"@

    # 输出到控制台
    Write-Output $output

    # 保存到文件
    $outputFile = "user_info.txt"
    $output | Out-File -FilePath $outputFile -Encoding UTF8
    Write-Output "User information saved to $outputFile"
} catch {
    Write-Output "Error: Could not retrieve user info using Get-LocalUser."
    Write-Output "Exception Message: $($_.Exception.Message)"
    Write-Output "Falling back to basic system commands..."

    # Fallback to basic commands
    $basicOutput = "=== Basic User Information ===`n"
    $basicOutput += "User (from environment): $env:USER`n"
    $basicOutput += "Home Directory: $env:HOME`n"
    $basicOutput += "User ID: $env:SUDO_UID or $(id -u)`n"
    $basicOutput += "Groups: $(groups)`n"
    
    Write-Output $basicOutput
    
    # 保存到文件
    $outputFile = "user_info.txt"
    $basicOutput | Out-File -FilePath $outputFile -Encoding UTF8
    Write-Output "Basic user information saved to $outputFile"
}
