# Function to check the status of a given service
function Get-ServiceStatus {
    param($serviceName)
    # Get the status of the specified service
    $service_status = (Get-Service -Name $serviceName).Status
    # If the service is stopped, return false; otherwise, return true
    if ($service_status -eq "Stopped") {
        return $false
    }
    else {
        return $true
    }    
}

$services = @("wuauserv", "wscsvc", "WinDefend", "spooler", "BITS")

# Accessing an array element by index
Write-Host $services[0]
Write-Host $services[2]

$services[0] = "w32time"

# Accessing an array element by index
Write-Host $services[0]
Write-Host $services[2]

# Example of array slicing
$subServices = $services[0..2]
Write-Host $subServices

# Looping through an array
foreach ($service in $services) {
    # Check the status of the current service
    if (Get-ServiceStatus $service) {
        Write-Host "$service is running"
    }
    else {
        Write-Host "$service is stopped"
    }
}

$services = @(
    @("wuauserv", "Windows Update", "TryStart", "Critical: Windows Update Service is vital for receiving updates"),
    @("WinDefend", "Windows Defender", "TryStart", "Critical: Windows Defender Service is vital for protecting your system"),
    @("spooler", "Print Spooler", "AlertOnly", "Non-critical: Print Spooler is for printing services"),
    @("BITS", "Background Intelligent Transfer Service", "Ignore", "Non-critical: BITS handles background data transfers")
)

Write-Host "`n`n$($services[0][1])"
$services[2][1] = "Super Duper Print Spooler Service"
Write-Host "$($services[2][1])"
$criticalServices = $services[0..1]
Write-Host $criticalServices

foreach ($service in $services) {
    # Extract information from the inner array
    $serviceName = $service[0]
    $serviceDisplayName = $service[1]
    $serviceAction = $service[2]
    $diagnosticMessage = $service[3]

    if (Get-ServiceStatus $serviceName) {
        Write-Host "`n$serviceDisplayName is running."
    }
    else {
        # If the service is not running, display the diagnostic message
        Write-Host "`n$serviceDisplayName is stopped. $diagnosticMessage"

        # Perform action based on serviceAction value
        if ($serviceAction -eq "TryStart") {
            Write-Host "Attempting to start $serviceDisplayName..."
            # Start-Service $serviceName
        }
        elseif ($serviceAction -eq "ALertOnly") {
            Write-Host"Alert: $serviceName ($serviceDisplayName) is not running, but no action will be taken at this time."
        }
        else {
            Write-Host "No action will be taken for $serviceName ($serviceDisplayName)."
        }
    }
}