# PowerShell script to get list of processes and save to a file with random name
$processes = Get-Process
$randomName = [System.IO.Path]::GetRandomFileName()
$randomName = $randomName -replace "\.", ""  # Remove the extension from the random name
$outputFile = "${randomName}.txt"
$processes | Out-File -FilePath $outputFile
Write-Host "Process list saved to $outputFile"