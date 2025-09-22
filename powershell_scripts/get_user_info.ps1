# Get current user information
$currentUser = whoami
Write-Output "Current User: $currentUser"

# Get detailed user information
$userInfo = Get-LocalUser -Name $currentUser
$userInfo | Format-List *