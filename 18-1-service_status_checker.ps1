param([string]$service_name) 
Write-Host $service_name

$service = Get-Service -Name $service_name

if ($service.Status -eq "Stopped" -or $service.Status -eq "Paused") {
    $sleep_time = 5
    for ($i = 1; $i -le 5; ++$i) {
        check-service $service_name
        Start-Service -Name $service_name -Whatif
        if ($service.Status -eq "Running") {
            Write-Host "Service $service_name is now running"
            break
        }
        elseif ($i -ne 5) {
            Write-Host "Service $service_name is not running yet. Sleeping for $sleep_time seconds..."          
            Start-Sleep -Seconds $sleep_time
            # Increase sleep time by 5 seconds
            $sleep_time += 5
        }
    }
}
elseif ($service.Status -eq "Running") {
    Write-Host "Service $service_name is running"
}