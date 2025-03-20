function Get-ProcessStatus {
    param($processName)
    try {
        $processStatus = Get-Process -Name $processName 
        $processID = $processStatus.ID
        Write-Host "Process is running. ID: $processID"
        return $true
    }
    catch {
        Write-Host "Process is not running."
        # Start-Process $processName
        return $false
    }
}

# Get-ProcessStatus 'notepad'