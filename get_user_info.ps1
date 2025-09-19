# Get current user information
$user = [Environment]::GetEnvironmentVariable('USER')
$homeDir = [Environment]::GetEnvironmentVariable('HOME')

# Create a hashtable with the information
$userInfo = @{
    User = $user
    HomeDirectory = $homeDir
}

# Convert the hashtable to JSON and output it
$userInfo | ConvertTo-Json