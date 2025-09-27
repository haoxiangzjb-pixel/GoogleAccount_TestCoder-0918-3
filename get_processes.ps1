# PowerShell script to get a list of processes and save to a file with a random name

# Define the output directory
$outputDirectory = "/workspace"

# Generate a random filename
$randomFileName = "processes_$(Get-Random).txt"
$outputPath = Join-Path $outputDirectory $randomFileName

# Get the list of processes and export to the random file
Get-Process | Out-File -FilePath $outputPath

Write-Output "Process list saved to $outputPath"