function Get-FilesByExtension {
    param (
        [string]$path,
        [string[]]$extensions
    )
    $totalFiles = 0
    $totalSize = 0
    foreach ($extension in $extensions) {
        # has a parameter set that accepts positional parameters of Path and Filter
        $files = Get-ChildItem  $path  *.$extension
        $count = $files.Count
        $files
        Write-Host "Number of $extension files: $($count)"
        $size = ($files | Measure-Object -Property Length -Sum).Sum / 1MB
        $totalFiles += $count
        $totalSize += $size
    }
    Write-Host "Total number of files: $totalFiles"
    Write-Host "Total size of files: $($totalSize.ToString('N4')) MB"
}

$myExtensions = @('txt', 'pdf', 'csv', 'xlsx')

Get-FilesByExtension -path './' -extensions $myExtensions