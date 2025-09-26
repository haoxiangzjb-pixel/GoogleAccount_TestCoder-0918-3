# PowerShell script to get current user information and save it to a file
# Get the current user's details
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain
# Define a random file name
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".txt"
# Save the user information to the randomly named file
$userInfo | Out-File -FilePath $randomFileName
Write-Host "User information saved to $randomFileName"