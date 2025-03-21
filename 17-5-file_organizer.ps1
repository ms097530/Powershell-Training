# Define a hastable mapping file extensions to categories
# This allows for easy categorization of files based on their extensions
# The key is the file extension and the value is the category
$categoryMap = @{
    ".txt"     = "Documents"
    ".doc"     = "Documents"
    ".docx"    = "Documents"
    ".pdf"     = "Documents"
    ".xls"     = "Documents"
    ".xlsx"    = "Documents"
    ".ppt"     = "Documents"
    ".pptx"    = "Documents"
    ".jpg"     = "Images"
    ".jpeg"    = "Images"
    ".png"     = "Images"
    ".gif"     = "Images"
    ".mp3"     = "Audio"
    ".wav"     = "Audio"
    ".wma"     = "Audio"
    ".mp4"     = "Video"
    ".avi"     = "Video"
    ".wmv"     = "Video"
    ".zip"     = "Archives"
    ".rar"     = "Archives"
    ".aspx.vb" = "Code"
}

# Function to move a file to its category folder
function Move-FileToCategory($file, $category) {
    # Construct the path for the destination folder
    $destinationFolder = "$env:USERPROFILE\Desktop\$category"
    # Create the destination folder if it does not exist
    if (-not (Test-Path $destinationFolder)) {
        New-Item -ItemType Directory -WhatIf -Path  $destinationFolder | Out-Null
    }
    Write-Information "Destination: $destinationFolder" -InformationAction Continue
    # Move the file to the destination folder
    Move-Item -Path $file -Destination $destinationFolder -WhatIf
}

$files = @("moveme.txt", "moveme.mp3", "moveme.wav", "moveme.aspx.vb")

foreach ($file in $files) {
    $root = $env:USERPROFILE
    $path = $root + "\" + $file
    # Leverage string Split overload to split the string only into two
    $extension = "." + (Get-Item $path).Name.Split(".", 2)[1]

    if ($categoryMap.ContainsKey($extension)) {
        Move-FileToCategory -file $path -category $categoryMap[$extension]
    }
    else {
        Write-Host "No category found for file: $file" -ForegroundColor Red
    }
}