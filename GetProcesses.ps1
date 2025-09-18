# PowerShell script to get list of processes and save to file with random name

# Generate a random file name
$randomName = -join ((65..90) + (97..122) | Get-Random -Count 10 | ForEach-Object {[char]$_})
$fileName = "ProcessList_$randomName.txt"

# Get the list of processes
$processes = Get-Process

# Save the processes to the file
$processes | Out-File -FilePath $fileName

# Output confirmation
Write-Host "Process list saved to $fileName"