# Welcome message
Write-Host "Welcome to the File Renamer!"

# Prompt the user for a filename
$fileName = Read-Host "Enter the name of the file you want to rename (including extension)"

# Check if the file exists
if (Test-Path $fileName) {
    Write-Host "File found! Preparing to rename..."

    $fileInfo = Get-Item $fileName

    # $fileInfo | Get-Member | Format-Table -Wrap
    
    $creationTime = $fileInfo.CreationTime.ToString('yyyy-MM-dd')
    # Write-Host $creationTime
    $creationTime = Get-Date $fileInfo.CreationTime -Format 'yyyy-MM-dd'
    # Write-Host $creationTime
    
    # Create the new name
    # Method 1: using string concatenation
    $newFileName = $creationTime + "_" + $fileInfo.BaseName + $fileInfo.Extension   

    # Method 2: using string expansion
    $newFileName = "$($creationTime)_$($fileInfo.BaseName)$($fileInfo.Extension)"

    Rename-Item -Path $fileName -NewName $newFileName

    Write-Host "Filename successfully changed from $($fileName) to $($newFileName)."
}
else {
    Write-Host "Error: The file $fileName does not exist in the current directory."
    exit
}