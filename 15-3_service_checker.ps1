# Function to check the status of a given service
function Get-ServiceStatus {
    param(
        # not necessary, but can be helpful for readability and in combination with other attributes
        [Parameter(Position = 0, Mandatory = $true)]
        $serviceName,     
        [Parameter(Position = 1)]
        # check that parameter is one of these values
        [ValidateSet("Start", "Stop", "None")]
        # set type and default value
        [string]$action = "None"
    )
    # Check the status of a given service
    $service_status = (Get-Service -Name $serviceName).Status
    if ($service_status -eq "Stopped") {
        Write-Host "$serviceName is not running."
        if ($action -eq 'Start') {
            Write-Host "Starting $serviceName service..."
            # Start-Service -Name $serviceName
        }
    }
    else {
        Write-Host "$serviceName is currently running."
        if ($action -eq 'Stop') {
            Write-Host "Stopping $serviceName service..."
            # Stop-Service -Name $serviceName
        }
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