# Get system information
$computerName = $env:COMPUTERNAME
$osInfo = Get-CimInstance Win32_OperatingSystem
$cpu = (Get-CimInstance Win32_Processor).LoadPercentage
$totalMemory = $osInfo.TotalVisibleMemorySize / 1MB
$freeMemory = $osInfo.FreePhysicalMemory / 1MB
$totalSpace = (Get-CimInstance -ClassName Win32_LogicalDisk | Where-Object DeviceID -eq 'C:').Size / 1GB
$freeSpace = (Get-CimInstance -ClassName Win32_LogicalDisk | Where-Object DeviceID -eq 'C:').FreeSpace / 1GB

# Create the report
$report = "System Health Report`n"
$report += "--------------------`n"
$report += "--------------------`n"
$report += "Generated on: {0:yyyy-MM-dd HH:mm:ss}`n`n" -f (Get-Date)

$report += "Computer Name: {0}`n" -f $computerName
$report += "OS Name: {0}`n" -f $osInfo.Caption
$report += "OS Version: {0}`n`n" -f $osInfo.Version
$report += "CPU Usage: {0}%`n" -f $cpu
$report += "Memory: {0:N2} GB free of {1:N2} GB`n" -f $freeMemory, $totalMemory
# 0 and 1 are indexes, N2 = number of decimal spaces
$report += "Disk (C:): {0:N2} GB free of {1:N2} GB`n" -f $freeSpace, $totalSpace

# Calculate and add usage percentages
$memoryUsagePercent = 100 - (($freeMemory / $totalMemory) * 100)
$diskUsagePercent = 100 - (($freeSpace / $totalSpace) * 100)
$report += "`nUsage Percentages:`n"
$report += "Memory: {0:N2}% used`n" -f $memoryUsagePercent
$report += "Disk (C:): {0:N2}% used`n`n" -f $diskUsagePercent

# * Create System Uptime report
$uptime = (Get-Date) - $osInfo.LastBootUpTime
$uptimeDays = $uptime.Days
$uptimeHours = $uptime.Hours
$uptimeMinutes = $uptime.Minutes
# * this method returns an integer based on which datetime is earlier
# $datediff = [datetime]::Compare((Get-Date), $uptime)

$report += "System Uptime: {0}`n`n" -f $(
    $uptimeString = ""
    if ($uptimeDays -gt 0) {
        $uptimeString += "$uptimeDays days, "
    }
    if ($uptimeHours -gt 0 -or $uptimeDays -gt 0) {
        $uptimeString += "$uptimeHours hours, "
    }
    $uptimeString += "$uptimeMinutes minutes"
    # * output from script block
    $uptimeString
)

# Add last boot time to report
$report += "Last bootup time: {0:yyyy-MM-dd HH:mm:ss}`n" -f $osInfo.LastBootUpTime

# Display the report
Write-Host $report

# Optionally, save the report to a file
Write-Host "`nSaving to file...`n"
$report | Out-File -FilePath ("SimpleSystemHealthReport{0}.txt" -f (Get-Date -Format 'yyyy-MM-dd'))
Write-Host "File saved!`n"