# Set the error action preference to 'Stop'
# This will cause non-terminating errors to become terminating errors
$ErrorActionPreference = 'Stop'

# Define paths
$configPath = "C:\ImportantApp\settings.txt"
$backupFolder = "C:\Backups"

# Check if configuration file exists
if (!(Test-Path $configPath)) {
    Write-Error "Configuration file not found. Exiting..."
    Exit
}

# Create backup folder if it doesn't exist
if (!(Test-Path $backupFolder)) {
    New-Item -Path $backupFolder -ItemType Directory -ErrorAction Stop
}

# Generate a unique backup file name with timestamp
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$configObject = Get-ChildItem $configPath
$backupPath = "$backupFolder\$($configObject.BaseName)_$timestamp$($configObject.Extension)"

# Copy the configuration file to the backup location
Copy-Item -Path $configPath -Destination $backupPath

Write-Host "Backup created successfully at: $backupPath"