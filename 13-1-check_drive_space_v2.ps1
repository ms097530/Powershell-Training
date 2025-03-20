# Get total space on C drive in GB, rounded to 2 decimal places
$totalSpace = [math]::Round((Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='C:'").Size / 1GB, 2)

# Get free space on C drive in GB, rounded to 2 decimal places
$freeSpace = [math]::Round((Get-CimInstance -ClassName Win32_LogicalDisk | Where-Object DeviceID -eq 'C:').FreeSpace / 1GB)

# $consumedSpace = [math]::Round((Get-CimInstance -ClassName Win32_logicalDisk -Filter "DeviceID='C:'").)
$consumedSpace = ($totalSpace - $freeSpace)
$consumedPercentage = ($consumedSpace / $totalSpace) * 100
$freePercentage = ($freeSpace / $totalSpace) * 100


Write-Host "Total space: $totalSpace GB"
Write-Host "Free space: $freeSpace GB"
Write-Host "Consumed space: $consumedSpace GB"
Write-Host "Percent free space: ${freePercentage}%" 
Write-Host "Percent consumed: ${consumedPercentage}%"

if ($freeSpace -gt 50) {
    Write-Host "Plenty of space available! You're good!"
}
else {
    Write-Host "Critical: Almost full! Time to delete some files!"
}