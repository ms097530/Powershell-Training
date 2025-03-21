$highMemoryProcesses = [System.Collections.ArrayList]::new(
    (Get-Process | Where-Object { $_.WorkingSet64 -gt 100MB })
)
$allProcesses = [System.Collections.ArrayList]::new(
    (Get-Process)
)                   

# Create custom property named MemoryMB that converts WorkingSet64 to MB then output the name and MemoryMB in list format, sorted from most memory hungry to least
# ? NOTE: Sort-Object converts the ArrayList to an Array, so we lose the ArrayList functionality; to convert back to ArrayList, use [System.Collections.ArrayList]::new()
$highMemoryProcesses | Select-Object -Property Name, @{Name = "MemoryMB"; Expression = { [math]::Round($_.WorkingSet64 / 1MB, 2) } } | Sort-Object -Property MemoryMB -Descending | Format-List Name, MemoryMB

# Output total memory usage of high memory processes
$hungryMemoryUsage = [math]::Round(($highMemoryProcesses | Measure-Object -Property WorkingSet64 -Sum).Sum / 1MB, 2)
Write-Host "Total memory usage of high memory processes: $hungryMemoryUsage MB" -ForegroundColor Yellow

# Output total memory usage of all processes
$totalMemory = [math]::Round(($allProcesses | Measure-Object -Property WorkingSet64 -Sum).Sum / 1MB, 2)
Write-Host "Total memory usage of all processes: $totalMemory MB" -ForegroundColor Green