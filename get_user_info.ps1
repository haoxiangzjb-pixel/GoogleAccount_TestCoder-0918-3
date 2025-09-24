# PowerShell Script to get current user info and save to a randomly named .ps1 file

# Get user information
# Note: This example uses $env:USER and $env:HOSTNAME which are available in Linux bash.
# In a real Windows PowerShell environment, you would use $env:USERNAME and $env:USERDOMAIN.
$userName = $env:USER
$computerName = $env:HOSTNAME

# Create a hash table for user info
$userInfo = @{
    UserName = $userName
    ComputerName = $computerName
    Date = Get-Date
}

# Convert to string
$userInfoString = $userInfo | Out-String

# Generate a random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# Write the user info to the random file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "Current user info gathered:"
Write-Output $userInfoString
Write-Output "Information saved to: $randomFileName"