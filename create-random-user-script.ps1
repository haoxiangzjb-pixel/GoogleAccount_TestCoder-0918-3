# PowerShell script to create a random-named .ps1 file with user information script
Write-Host "Creating random-named PowerShell script with user information..."

# Generate a random filename
$randomString = -join ((65..90) + (97..122) | Get-Random -Count 10 | ForEach-Object {[char]$_})
$randomFileName = "user-info-$randomString.ps1"

# User information script content
$userInfoScript = @'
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
'@

# Write the user information script to the randomly named file
$userInfoScript | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Created random-named file: $randomFileName"
Write-Host "File location: $(Get-Location)\\$randomFileName"