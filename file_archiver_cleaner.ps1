# Script: Automated File Archiver and Cleaner

# Define paths
$sourceFolder = "Desktop"
$archiveFolder = "Desktop\Archives"

# Check if source folder exists
if (!(Test-Path $sourceFolder)) {
    Write-Host "Error: Source folder does not exist: $sourceFolder"
    exit
}

# Ensure archive folder exists
if (!(Test-Path $archiveFolder)) {
    New-Item -ItemType Directory -Path $archiveFolder -ErrorAction Stop
    Write-Host "Created archive folder: $archiveFolder"
}

# Get files older than 30 days
$oldFiles = [System.Collections.ArrayList]::new()
$cutOffDate = (Get-Date).AddDays(-30)
# Get files - if a file can't be accessed, skip it and continue
foreach ($file in Get-ChildItem -Path $sourceFolder -File -ErrorAction Continue) {
    if ($file.LastWriteTime -lt $cutOffDate) {
        [void]$oldFiles.Add($file)
    }
}

# Process each file
foreach ($file in $oldFiles) {

    try {
        # Compress the archived file
        Compress-Archive -Path $file.FullName -DestinationPath "$archiveFolder\$($file.BaseName).zip" -WhatIf -ErrorAction Inquire
        Write-Host "Compressed file: $($file.Name)"
    }
    catch {
        # if compression fails, attempt to copy the file
        Write-Error "Failed to compress $($file.Name). Attempting to copy instead."
        Copy-Item -Path $file.FullName -Destination $archiveFolder -WhatIf -ErrorAction Inquire
        Write-Host "Copied file to the archive folder: $($file.Name)"
    }
    finally {
        # Attempt to delete the original file, regardless of success or failure of compression/copy
        Write-Host "Attempting to delete  original file: $($file.Name)"

        #Delete the original (optionally)
        #Remove-Item -Path $file.FullName -ErrorAction SilentlyContinue
    }
    

    
}

# Clean up old archive files (older than 1 year)
$oldArchivesCount = 0
$cutOffDate = (Get-Date).AddYears(-1)
$allFiles = Get-ChildItem -Path $archiveFolder -File

foreach ($file in $allFiles) {
    if ($file.LastWriteTime -lt $cutOffDate) {
        $oldArchivesCount++
        Remove-Item -Path $file.FullName -WhatIf -ErrorAction Continue
        Write-Host "Removed old archive: $file"
    }
}

# Generate and display summary
$summary = "File Archiving and Cleaning Summary:`n"
$summary += "------------------------------------`n"
$summary += "Files moved to archive: {0}`n" -f $oldFiles.Count
$summary += "Old archives removed: {0}" -f $oldArchivesCount
Write-Host $summary

# Prompt user for file list viewing if we processed any files
if ($oldFiles.Count -gt 0 -or $oldArchivesCount -gt 0) {
    if (Read-Host "Do you want to view the list of processed files? (Y/N)" -eq 'Y') {
        $oldFiles | Select-Object Name, LastWriteTime
    }
}
