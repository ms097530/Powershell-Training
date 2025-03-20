Import-Module "./15-2-Get-ProcessStatus.ps1"

function Set-ProcessStatus {
    param(
        [Parameter(Mandatory = $true)]
        [string]$processName,
        [Parameter(Mandatory = $true)]
        [ValidateSet('Start', 'Stop', 'Restart', 'Get')]
        [string]$action
    )

    $processStatus = Get-ProcessStatus $processName
    Write-Host $processStatus

    if (!$processStatus -and $action -eq 'Start') {
        Write-Host "Starting $processName process..."
        # Start-Process $processName
    }
    elseif ($processStatus -and $action -eq 'Stop') {
        Write-Host "Stopping $processName process..."
        # Stop-Process $processName -Force
    }
    elseif ($action -eq 'Restart') {
        if (!$processStatus) {
            Write-Host "I can't restart a process that isn't running."
        }
        else {
            Write-Host "Restarting $processName process..."
            # Stop-Process $processName -Force
            # Start-Process $processName
        }
    }
    elseif ($processStatus -and $action -eq 'Get') {
        Get-Process $processName
    }
    else {
        Write-Host "No action to take."
    }
}