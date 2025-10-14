# PowerShell script to get current user info and save to a randomly named file

# Get the current username
$currentUserName = [System.Environment]::UserName
$currentUserPrincipal = $env:USERNAME
$currentUserDomain = $env:USERDOMAIN

# Create a hashtable to hold the user info
$userInfo = @{
    "Username" = $currentUserPrincipal
    "Domain" = $currentUserDomain
    "Display Name" = $currentUserName
}

# Convert the hashtable to a string representation
$userInfoString = $userInfo | Out-String

# Generate a random filename
$randomFileName = "user_info_" + (Get-Random) + ".txt"

# Save the user info string to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName

Write-Host "Current user information:"
Write-Host $userInfoString
Write-Host "Information saved to file: $randomFileName"