# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserSID" = (Get-WmiObject Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME -and $_.Domain -eq $env:USERDOMAIN}).SID
    "HomeDirectory" = $env:USERPROFILE
    "PSVersion" = $PSVersionTable.PSVersion.ToString()
}

# Convert user info to PowerShell hashtable string
$userInfoString = "`$currentUserInfo = @{`n"
$userInfoString += "    UserName = '$($currentUserInfo.UserName)'`n"
$userInfoString += "    UserDomain = '$($currentUserInfo.UserDomain)'`n"
$userInfoString += "    ComputerName = '$($currentUserInfo.ComputerName)'`n"
$userInfoString += "    UserSID = '$($currentUserInfo.UserSID)'`n"
$userInfoString += "    HomeDirectory = '$($currentUserInfo.HomeDirectory)'`n"
$userInfoString += "    PSVersion = '$($currentUserInfo.PSVersion)'`n"
$userInfoString += "}`n`n"
$userInfoString += "# Display user information`n"
$userInfoString += "Write-Host \"User Information:\"`n"
$userInfoString += "Write-Host \"-------------------\"`n"
$userInfoString += "Write-Host \"Username: $($currentUserInfo.UserName)\"`n"
$userInfoString += "Write-Host \"Domain: $($currentUserInfo.UserDomain)\"`n"
$userInfoString += "Write-Host \"Computer: $($currentUserInfo.ComputerName)\"`n"
$userInfoString += "Write-Host \"PowerShell Version: $($currentUserInfo.PSVersion)\"`n"

# Generate a random filename with .ps1 extension
$randomFileName = "user_info_" + (Get-Random -Maximum 10000) + ".ps1"

# Save the user information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host "User Info:"
Write-Host "Username: $($currentUserInfo.UserName)"
Write-Host "Domain: $($currentUserInfo.UserDomain)"
Write-Host "Computer: $($currentUserInfo.ComputerName)"