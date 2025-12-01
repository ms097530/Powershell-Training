$processes = @("notepad", "chrome", "explorer")

$cpuThreshold = 10
$checkInterval = 5
$cpuUsageArr = New-Object System.Collections.ArrayList

do {
    # check all processes until at least one exceeds cpu threshold in a pass
    foreach ($process in $processes) {
        # checks each process once for cpu usage over threshold
        $cpuStart = (Get-Process -Name $process -ErrorAction SilentlyContinue | Measure-Object -Property CPU -Sum ).Sum
        Start-Sleep -Seconds $checkInterval
        $cpuEnd = (Get-Process -Name $process -ErrorAction SilentlyContinue | Measure-Object -Property CPU -Sum ).Sum
        # CPU usage % = (delta cpu seconds / (elapsed time seconds * number of logical cores)) * 100
        $cpuUsage = (($cpuEnd - $cpuStart) / ($checkInterval * [Environment]::ProcessorCount)) * 100
        if ($cpuUsage -gt $cpuThreshold) {
            $cpuUsageArr.Add(@($cpuUsage, $process))
        }
        Write-Host "CPU usage for $($process): $cpuUsage%"

        if ($cpuUsageArr.Count -gt 0) {
            break
        }
    }    
    Start-Sleep -Seconds $checkInterval
} while ($cpuUsageArr.Count -eq 0)

foreach ($processInfo in $cpuUsageArr) {
    Write-Host "Process: $($processInfo[1]) exceeded CPU usage threshold of $cpuThreshold%: $($processInfo[0])%"
}