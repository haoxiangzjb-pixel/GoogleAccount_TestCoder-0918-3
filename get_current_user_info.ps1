# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CurrentTimeZone, BootUpTime
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userDetails = @{
    Name = $currentUser.Name
    UserPrincipalName = $currentUser.User
    Groups = $currentUser.Groups | ForEach-Object { try { $_.Translate([System.Security.Principal.NTAccount]).Value } catch { $_.Value } }
}

# Create a script content with the user information
$scriptContent = @"
# Generated PowerShell script with user information
# Created on: $(Get-Date)

Write-Host "Current User Information:"
Write-Host "=========================="
Write-Host "Username: $($currentUser.Name)"
Write-Host "User Principal Name: $($currentUser.User)"
Write-Host "Windows Product: $($currentUserInfo.WindowsProductName)"
Write-Host "Windows Version: $($currentUserInfo.WindowsVersion)"
Write-Host "Current Time Zone: $($currentUserInfo.CurrentTimeZone)"
Write-Host "Boot Up Time: $($currentUserInfo.BootUpTime)"

# Groups information
Write-Host "Groups:"
foreach(`$group in @($($userDetails.Groups | ConvertTo-Json -Compress))) {
    Write-Host "  - `$group"
}
"@

# Generate a random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# Save the script content to the randomly named file
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host "File location: $(Join-Path (Get-Location) $randomFileName)"