$report = "System Uptime Report`n"
$report += "--------------------`n"
$report += "--------------------`n"

$osInfo = Get-CimInstance Win32_OperatingSystem
$uptime = (Get-Date) - $osInfo.LastBootUpTime
# * this method returns an integer based on which datetime is earlier
# $datediff = [datetime]::Compare((Get-Date), $uptime)

$report += "Last boot: {0}`n" -f $uptime
$report += "`nTime booted`n"
$report += "------------`n"
$report += "Days: {0}`n" -f $uptime.Days
$report += "Hours: {0}`n" -f $uptime.Hours
$report += "Minutes: {0}`n" -f $uptime.Minutes

# Write-Host $report

Write-Host "`nSaving to file...`n"
$report | Out-File -FilePath ("uptime_report_{0}.txt" -f (Get-Date -Format 'yyyy-MM-dd'))
Write-Host "File saved!`n"