# PowerShell script to list running services and save to a file with a random name
$services = Get-Service | Where-Object {$_.Status -eq "Running"}
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"
$services | Out-File -FilePath $randomFileName
Write-Output "Running services saved to $randomFileName"