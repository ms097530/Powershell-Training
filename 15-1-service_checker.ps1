# Function to check the status of a given service
function Get-ServiceStatus {
    param($serviceName)
    # Check the status of a given service
    $service_status = (Get-Service -Name $serviceName).Status
    if ($service_status -eq "Stopped") {
        # just using false would be interpreted as a string - need $ in front (same for true)
        return $false
    }
    else {
        return $true
    }
}

# Example usage:
Get-ServiceStatus "wuauserv"
Get-ServiceStatus "windefend"
Get-ServiceStatus "wscsvc"

if (Get-ServiceStatus "wuauserv") {
    Write-Host "Windows Update service is running."
}
else {
    Write-Host "Windows Update service is not running. Attemping to start..."
    # Uncomment the following line to actually start the service
    # Start-Service -Name "wuauserv"
}

if (Get-ServiceStatus "windefend") {
    Write-Host "Windows Defender service is running. Attempting to stop..."
    # Uncomment the following line to actually stop the service
    # Stop-Service -Name "windefend"
}
else {
    Write-Host "Windows Defender service is stopped."
}