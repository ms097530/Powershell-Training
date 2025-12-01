# Define a hashtable mapping file extensions to categories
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
    # Should serve as catch-all for files not specifically listed
    "."        = "Miscellaneous"
}

$root = "$env:USERPROFILE\Desktop"

# Function to move a file to its category folder
function Move-FileToCategory($file, $category) {
    # Construct the path for the destination folder
    $destinationFolder = "$root\$category"
    # Create the destination folder if it does not exist
    # [void] supresses output of New-Item
    if (-not (Test-Path $destinationFolder)) {
        [void](New-Item -ItemType Directory -Path  $destinationFolder -whatif -ErrorAction Stop)
    }
    Write-Information "Destination: $destinationFolder" -InformationAction Continue
    # Move the file to the destination folder
    Move-Item -Path $file -Destination $destinationFolder -WhatIf -ErrorAction Continue
}

$files = @("moveme.txt", "moveme.mp3", "moveme.wav", "moveme.aspx.vb", "dontmoveme.exe", 'test', 'random.txt', '.git_test')
$numMovedFiles, $numProcessedInputs = 0
$extensionList = [System.Collections.ArrayList]::new()

foreach ($file in $files) {
    if (Test-Path $file) {
        $extension = ""
        # Leverage string Split overload to split the string only into two
        $extension = "." + (Get-Item $file).Name.Split(".", 2)[1]

        if ($categoryMap.ContainsKey($extension)) {
            Move-FileToCategory -file $file -category $categoryMap[$extension]
            $extensionList.Add($extension) | Out-Null
            $numMovedFiles++
        }
        else {
            Move-FileToCategory -file $file -category $categoryMap["."]
            $extensionList.Add($extension) | Out-Null
            $numMovedFiles++
        }
    }
    else {
        Write-Host "File not found: $file" -ForegroundColor Red
    }
    
    $numProcessedInputs++
}

Write-Host "`n" # Add some space between the output and the rest of the script

Write-Host "Relevant file locations by category:".ToUpper() -ForegroundColor DarkGreen
$uniqueExtensions = $extensionList | Sort-Object -Unique | ForEach-Object {
    if ($_ -eq ".") {
        "No extension"
    }
    else {
        $_
    }
}
$relevantLocations = @{} # Hashtable to store the relevant locations
$uniqueExtensions | ForEach-Object {
    if ($categoryMap.ContainsKey($_)) {
        if (!$relevantLocations.ContainsKey($categoryMap[$_])) {
            $relevantLocations[$categoryMap[$_]] = [System.Collections.ArrayList]::new()
        }
        $relevantLocations[$categoryMap[$_]].Add($_) | Out-Null
    }
    else {
        if (!$relevantLocations.ContainsKey($categoryMap["."])) {
            $relevantLocations[$categoryMap["."]] = [System.Collections.ArrayList]::new()
        }
        $relevantLocations[$categoryMap["."]].Add($_) | Out-Null
    }
}

$relevantLocations.GetEnumerator() | ForEach-Object {
    Write-Host "--- $($_.Key) ($root\$($_.Key)) ---" -ForegroundColor Cyan
    Write-Host $_.Value
    Write-Host "`n"
}


Write-Host "Moved $numMovedFiles files"
Write-Host "Processed $numProcessedInputs inputs"
# Output the unique extensions processed - in the case of ".", output "No extension" instead
Write-Host "Unique extensions processed: $($extensionList | Sort-Object -Unique | ForEach-Object {
    if ($_ -eq ".") {
        "No extension"
    }
    else {
        $_
    }
})"




