# PowerShell script to get current user info and save to a random file

# Get current user information
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, WindowsInstallationType
$currentPrincipal = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
$username = $currentPrincipal.Identity.Name
$isAdministrator = $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

# Create a hashtable with the information
$userData = @{
    Username = $username
    IsAdministrator = $isAdministrator
    OSInfo = $userInfo
}

# Generate a random filename
$randomFileName = "user_info_" + (Get-Random -Maximum 9999) + ".txt"

# Save the information to the random file
$userData | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information saved to $randomFileName"