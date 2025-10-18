# PowerShell script to get a list of processes and save to a file with a random name
$processes = Get-Process
$randomName = "processes_" + (Get-Random -Maximum 100000) + ".csv"
$processes | Export-Csv -Path $randomName -NoTypeInformation
Write-Output "Process list saved to $randomName"