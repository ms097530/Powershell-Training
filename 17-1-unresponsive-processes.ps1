# Initialize a flag to determine if there's any unresponsive process
$anyUnresponsive = $false

# Iterate through each process using a foreach loop
foreach ($process in Get-Process) {
    # Check if the process is unresponsive
    if (!$process.Responding) {
        Write-Output "Process: $($process.Name) is not responding."

        $anyUnresponsive = $true
    }
}

# Check the flag and print the appropriate message
if (!$anyUnresponsive) {
    Write-Output "All processes are responding. All clear!"
}