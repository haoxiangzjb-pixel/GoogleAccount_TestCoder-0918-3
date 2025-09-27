# PowerShell script to get processes and save to a file with a random name

# Get the list of processes
$processes = Get-Process

# Generate a random file name
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".csv"

# Export the processes to the CSV file
$processes | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Host "Process list exported to $randomFileName"