param (
    [string]$Path = "./",
    [string[]]$Extensions = @("txt", "pdf", "docx", "csv", "log", "xlsx")
)

# Initialize outer array
# use ArrayList for efficiency
$files = [System.Collections.ArrayList]@()

foreach ($extension in $Extensions) {
    # Get all files with the specified extension
    $filesInExtension = Get-ChildItem -Path $Path -Filter "*.$extension"

      
    foreach ($file in $filesInExtension) {
        $fileData = @(
            $file.Name,
            $extension,
            $file.Length,
            $file.LastWriteTime
        )
        # Add the file data to the outer array
        $files.Add($fileData)
    }
}

foreach ($file in $files) {
    # Extract information from the inner array
    $fileName = $file[0]
    $fileExtension = $file[1]
    $fileSize = $file[2]
    $lastModified = $file[3]

    Write-Host "File Name: $fileName"
    Write-Host "File Extension: $fileExtension"
    Write-Host "File Size: $fileSize bytes"
    Write-Host "Last Modified: $lastModified"
    Write-Host ""
}

$sortedFiles = $files | Sort-Object { $_[2] } -Descending
foreach ($fileInfo in $sortedFiles) {
    $fileName = $fileInfo[0]
    $fileSize = $fileInfo[2]

    # Display sorted files with their sizes
    Write-Host "File: $fileName, Size $fileSize bytes"
}