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