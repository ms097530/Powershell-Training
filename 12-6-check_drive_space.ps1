# ** Code to get disk space individually
# $freeSpaceC = (Get-CimInstance -ClassName Win32_LogicalDisk | Where-Object DeviceID -eq 'C:').FreeSpace / 1GB
# $freeSpaceE = (Get-CimInstance -ClassName Win32_LogicalDisk | Where-Object DeviceID -eq 'E:').FreeSpace / 1GB

# Write-Output "Free space available in C: in GB: ${freeSpaceC}"
# Write-Output "Free space available in E: in GB: ${freeSpaceE}"

# ** Get local disks
$disks = (Get-CimInstance -ClassName Win32_LogicalDisk | Where-Object DriveType -eq 3)

Write-Output $disks

foreach ($disk in $disks) {
    # ** debugging code
    # if ($disk.PSObject.Properties['DeviceID'] -and $disk.PSObject.Properties['FreeSpace']) {
    #     Write-Output "Free space available"
    #     Write-Output $disk.PSObject.Properties['DeviceID']
    #     Write-Output $disk.DeviceID
    # }
    # else {
    #     Write-Output "Properties not found on disk object"
    # }
    # ** NOTE: use command substitution instead of string interpolation
    Write-Output "Free space available in $($disk.DeviceID) in GB: $([math]::Round($disk.FreeSpace / 1GB, 2))"
    Write-Output $disk
}