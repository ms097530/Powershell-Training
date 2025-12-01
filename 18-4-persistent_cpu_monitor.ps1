# Monitor CPU usage so that if it goes above 80% that an entry will be made in a log file for the current day with a timestamp
# Check CPU usage every 10 seconds

$logPath = "C:\Users\Student\OneDrive\Documents\Coding\SCRIPTS\Powershell\Udemy course\log"

$logFile = Join-Path -Path $logPath -ChildPath "cpu_usage_log-$(Get-Date -Format 'yyyy-MM-dd').txt"
$cpuThreshold = 80
$checkInterval = 10



while ($true) {
    # Get the current CPU usage
    $cpuUsage = Get-CimInstance -ClassName Win32_Processor | Measure-Object -Property LoadPercentage -Average | Select-Object -ExpandProperty Average

    if ($cpuUsage -gt 80) {
        Write-Host "CPU usage is above $cpuThreshold%: $cpuUsage%" -ForegroundColor Red
        # Log the CPU usage with a timestamp
        $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

        $logEntry = "$timestamp - CPU usage: $cpuUsage%" 
        # Creates file if one doesn't exist, otherwise appends to the file
        Add-Content -Path $logFile -Value $logEntry
        Write-Host "Logged CPU usage to $logFile"
    }
    else {
        Write-Host "CPU usage is normal: $cpuUsage%" -ForegroundColor Green
    }

    Start-Sleep -Seconds $checkInterval
}