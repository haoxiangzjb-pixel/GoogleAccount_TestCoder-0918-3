# PowerShell script to get process list and save to a random file
$processList = Get-Process
$outputFileName = "process_list_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
$processList | Out-File -FilePath $outputFileName
Write-Host "Process list saved to $outputFileName"