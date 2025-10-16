# PowerShell script to get current user information
# Generated with random filename

$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "Current User Information:"
Write-Host "Username: $($currentUser.Name)"
Write-Host "User Type: $($currentUser.User)"
Write-Host "Is Administrator: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# Alternative method using environment variables
Write-Host ""
Write-Host "Using Environment Variables:"
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"

# Additional user information
Write-Host ""
Write-Host "Additional Information:"
Write-Host "Home Directory: $env:USERPROFILE"
Write-Host "All Environment Variables Starting with 'USER':"
Get-ChildItem env:USER*