import os
import random
import string
import getpass

# 获取当前用户名
try:
    # 首先尝试通过环境变量获取
    current_user = os.getlogin()
except OSError:
    # 如果失败，尝试通过getpass获取
    current_user = getpass.getuser()

# 生成一个随机文件名前缀
random_prefix = ''.join(random.choices(string.ascii_letters, k=8))
filename = f"{random_prefix}_GetUserInfo.ps1"
filepath = f"/workspace/powershell_scripts/{filename}"

# PowerShell脚本内容
ps_script_content = f'''
# 获取当前用户信息
# 注意：在非Windows系统上，Get-LocalUser 可能不可用
try {{
    $currentUser = "{current_user}"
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
}} catch {{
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
}}
'''

# 将PowerShell脚本内容写入文件
with open(filepath, 'w') as f:
    f.write(ps_script_content)

print(f"PowerShell script created: {filepath}")