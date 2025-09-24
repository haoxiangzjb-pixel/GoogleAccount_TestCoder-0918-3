# PowerShell Script to Get Current User Information

# Get the current user's name
$currentUserName = $env:USERNAME
Write-Output "Current User Name: $currentUserName"

# Get the current user's domain (if applicable)
$currentUserDomain = $env:USERDOMAIN
Write-Output "Current User Domain: $currentUserDomain"

# Get the current user's home directory
$currentUserHomeDir = $env:USERPROFILE
Write-Output "Current User Home Directory: $currentUserHomeDir"

# Get the current user's SID (Security Identifier)
try {
    $currentUserSID = (Get-CimInstance -ClassName Win32_UserAccount -Filter "Name='$currentUserName' AND Domain='$currentUserDomain'").SID
    Write-Output "Current User SID: $currentUserSID"
} catch {
    Write-Warning "Could not retrieve SID. This might not be a local account or WMI access is restricted."
    Write-Output $_.Exception.Message
}

# Get more detailed information using whoami command
Write-Output "`nDetailed information from 'whoami':"
whoami /all