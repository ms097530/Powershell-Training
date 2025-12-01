# Set the error action preference to 'Stop'
# This will cause non-terminating errors to become terminating errors
$ErrorActionPreference = 'Stop'

# Define paths
$configPath = "ImportantApp\settings.txt"
$backupFolder = "Backups"
$errorLogPath = "Logs\backup_error_log.txt" # Path for error log file

# Check if configuration file exists
if (!(Test-Path $configPath)) {
    Write-Error "Configuration file not found. Exiting..."
    Exit
}

# Create error log file if it doesn't exist
if (!(Test-Path $errorLogPath)) {
    Write-Host "Creating error log file at $errorLogPath"
    New-Item -Path $errorLogPath -ItemType File
}

# Create backup folder if it doesn't exist
if (!(Test-Path $backupFolder)) {
    try {
        Write-Host "Creating backup folder at $backupFolder"
        New-Item -Path $backupFolder -ItemType Directory -ErrorAction Stop
    }
    catch {
        # Write-Error "Failed to create backup folder. Exiting..."
        # Add-Content -Path $errorLogPath -Value "${Get-Date}: Failed to create backup folder at $backupFolder"

        $errorMessage = "${Get-Date}: Failed to create backup folder at $backupFolder. Error: $($Error[0])"
        Add-Content -Path $errorLogPath -Value $errorMessage
        Write-Error "Error during initial checks $($Error[0])"

        Exit
    }
}

# Generate a unique backup file name with timestamp
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$configObject = Get-ChildItem $configPath
$backupPath = "$backupFolder\$($configObject.BaseName)_$timestamp$($configObject.Extension)"

try {
    throw "Simulated copy failure"  # Simulate a failure for demonstration purposes
    # Copy the configuration file to the backup location
    Copy-Item -Path $configPath -Destination $backupPath
}
catch {
    $errorMessage = "${Get-Date}: Failed to copy file from $configPath to $backupPath. Error: $($Error[0])"
    Add-Content -Path $errorLogPath -Value $errorMessage

    Write-Warning "Copy failed, attempting alternative method..."
    try {
        # Copy failed, grab content and create new file
        Get-Content -Path $configPath | Out-File -FilePath $backupPath
    }
    catch {
        # Can also use $_ to get the current error - local to catch blocks, captures the error being handled
        $errorMessage = "${Get-Date}: Alternative copy method failed from $configPath to $backupPath. Error: $_"
        Add-Content -Path $errorLogPath -Value $errorMessage

        Write-Error "All backup attempts have failed. Exiting..."
        Exit
    }
}
finally {
    Write-Host "Backup created successfully at: $backupPath"
}