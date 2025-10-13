# PowerShell script to get current user information
$currentUser = $env:USERNAME
$computerName = $env:COMPUTERNAME
$userDomain = $env:USERDOMAIN

Write-Output "Current User Information:"
Write-Output "Username: $currentUser"
Write-Output "Computer Name: $computerName"
Write-Output "User Domain: $userDomain"

# You can also use Get-ComputerInfo or Get-WMIObject for more details, but the above are basic environment variables.