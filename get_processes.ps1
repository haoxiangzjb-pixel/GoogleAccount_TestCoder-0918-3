# PowerShell script to get processes and save to a random-named file

# Define the random filename
$filename = "processes_C3pOuIOaGhVz.txt"

# Get the list of processes and export to the file
Get-Process | Out-File -FilePath $filename

Write-Host "Process list saved to $filename"