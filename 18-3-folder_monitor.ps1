# Set the path of the folder to monitor
$folderPath = "Desktop"


# Get the initial file count in the specified folder
$fileCount = (Get-ChildItem -Path $folderPath).Count

# Display initial information
Write-Host "Monitoring folder: $folderPath"
Write-Host "Initial file count: $fileCount"

# Infinite loop to monitor the folder
while ($true) {
    # Get current file count in the folder
    $currentFileCount = (Get-ChildItem -Path $folderPath).Count

    # Check if file count has changed
    if ($currentFileCount -ne $fileCount) {
        # Update the file count
        $fileCount = $currentFileCount

        #Display the updated file count
        Write-Host "File count changed: $fileCount"

        Write-Host "Files in folder: $(Get-ChildItem -Path $folderPath | Select-Object -ExpandProperty Name)"

        
    }

    Start-Sleep -Seconds 1
}