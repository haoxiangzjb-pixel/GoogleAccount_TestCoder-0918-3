# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get current user details
$currentPrincipal = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$username = $currentPrincipal.Name
$userPrincipal = [System.Security.Principal.WindowsPrincipal]::new($currentPrincipal)

Write-Host "Username: $username"
Write-Host "Is Elevated: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# Get additional user information using environment variables
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "User Name: $env:USERNAME"
Write-Host "User Profile: $env:USERPROFILE"

# Get user properties using Get-LocalUser (if available)
try {
    $localUser = Get-LocalUser -Name $env:USERNAME -ErrorAction SilentlyContinue
    if ($localUser) {
        Write-Host "Full Name: $($localUser.FullName)"
        Write-Host "Description: $($localUser.Description)"
        Write-Host "Enabled: $($localUser.Enabled)"
        Write-Host "Password Last Set: $($localUser.PasswordLastSet)"
        Write-Host "Last Logon: $($localUser.LastLogon)"
    }
} catch {
    Write-Host "Could not retrieve local user details: $_"
}

Write-Host "Script completed."
