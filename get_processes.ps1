# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename with timestamp and random string
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$randomString = -join ((65..90) + (97..122) | Get-Random -Count 10 | ForEach-Object {[char]$_})
$fileName = "processes_${timestamp}_${randomString}.txt"

# Get the list of processes and export to the file with random name
Get-Process | Out-File -FilePath $fileName

Write-Output "Process list saved to $fileName"