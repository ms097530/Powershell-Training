# Ask the user for the process name
$process_name = Read-Host "Enter the name of your application"

# Try to get the process
$process_object = Get-Process $process_name

# Check if the process is running and responding
# alternatively, -not $process_object
# or, !process_object
if ($process_object -eq $null) {
    Write-Host "${process_name} is not currently running."
}
elseif ($process_object.Responding) {
    Write-Host "${process_name} is working correctly."
}
else {
    Write-Host "${process_name} is unresponsive, closing..."
    $process_object.Kill()
}