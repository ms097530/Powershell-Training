Write-Host "1. Operating System"
Write-Host "2. CPU"
Write-Host "3. Total Memory"
Write-Host "4. Current user"

$choice = Read-Host "Enter your choice (1-4)"

switch ($choice) {
    "1" {
        # Retrieve OS info
        $os = Get-CimInstance Win32_OperatingSystem
        Write-Output "Name: $($os.Caption)"
        Write-Output "Version: $($os.Version)"
    }
    "2" {
        # Retrieve CPU info
        $cpu = Get-CimInstance Win32_Processor
        Write-Output "Name: $($cpu.Name)"
        Write-Output "Max speed: $($cpu.MaxClockSpeed)"
        Write-Output "Cores: $($cpu.NumberOfCores)"
    }
    "3" {
        # Retrieve RAM info
        $totalMemoryGB = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
        Write-Output "Total memory: ${totalMemoryGB}GB"
    }
    "4" {
        # Retrieve current user info
        $currentUser = $env:USERNAME
        Write-Output "Current user: ${currentUser}"
    }
    default {
        Write-Output "Invalid input. Run the script again."
    }
}