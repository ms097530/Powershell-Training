$ErrorActionPreference = 'Continue'

# Set a global variable for the last run time - persists even after script finishes running
# File is created if it does not exist
$global:lastRunTime = Get-Date
$globalPath = "$env:USERPROFILE/timesRan.txt"
# Use Raw flag to store entire contents into one string, rather than multiple objects on a line-by-line basis
$content = Get-Content $globalPath -Raw
$timesRan = [int]($content)
Write-Host "Content: $content   Times ran: $timesRan"
Write-Host ("Match: " + ($content -match '^\d+$'))
# Will reset if first line contains anything but numbers or file 
if (!$timesRan -or !($content -match '^\d+$')) {
    Write-Host 'Count not found or content invalid. Resetting counter...'
    $timesRan = 1
}
else {
    $timesRan += 1
}
Set-Content $globalPath -Value $timesRan
# Set-Variable -Name timesRan -Scope Global
# if ($global:timesRan -gt 0) {
#     $global:timesRan += 1
# }
# else {
#     $global:timesRan = 0
# }

Write-Host "Times script ran: $timesRan"

# Welcome message
Write-Host "`nWelcome to the Process checker!`n"

$ErrorActionPreference = "Continue"

# Initialize counters
$runningCount = 0
$notRunningCount = 0

# Function to check if a process is running
function Get-ProcessStatus {
    param(
        [Parameter(Mandatory = $true)]
        [string]$processName
    )
    # Try to get the process
    $process = Get-Process -Name $processName
    if ($process) {
        # Process is running, increment running count
        # script modifier to use variable at script level
        # NOTE: $ remove from variable and just prepended to "script"
        $script:runningCount++
        return $true
    }
    else {
        # Process is not running, increment not nning count
        $script:notRunningCount++
        return $false
    }
}

# Check Windows Explorer
if (Get-ProcessStatus "explorer") {
    Write-Host "Windows Explorer is running."
}
else {
    Write-Host "Windows Explorer is not running. :("
}

# Check Task Manager
if (Get-ProcessStatus "taskmgr") {
    Write-Host "Task Manager is running."
}
else {
    Write-Host "Task Manager is not running. This is normal if it hasn't been started."
}

# Check Windows Security
if (Get-ProcessStatus "SecurityHealthSysTray") {
    Write-Host "Windows Security is running."
}
else {
    Write-Host "Windows Security does not appear to be running. This might be a security concern."
}

# Check Windows Search
if (Get-ProcessStatus "searchapp") {
    Write-Host "Windows Search is running."
}
else {
    Write-Host "Windows Search is not running. This might affect system search functionality."
}

# Display summary
Write-Host "`nProcess Check Summary:"
Write-Host "Total processes checked: $($runningCount + $notRunningCount)"
Write-Host "Processes found running: $runningCount"
Write-Host "Processes not running: $notRunningCount"

