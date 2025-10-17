# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = "processes_" + (Get-Random -Maximum 10000) + ".txt"
$outputPath = Join-Path -Path $PWD -ChildPath $randomName

# Get the list of processes and export to the file
Get-Process | Out-File -FilePath $outputPath

Write-Output "Process list saved to: $outputPath"