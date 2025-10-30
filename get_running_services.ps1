# Using Get-Process as an alternative to list running services/processes in PowerShell Core
$runningProcesses = Get-Process
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"
$runningProcesses | Out-File -FilePath $randomFileName
Write-Output "Running processes saved to $randomFileName"