# Display menu options
Write-Host "Simple network troubleshooter"
Write-Host "1. Check Internet connection"
Write-Host "2. View IP Configuration"
Write-Host "3. Flush DNS"

# Get user input
$choice = Read-Host "Enter your choice (1-3)"

switch ($choice) {
    "1" {
        # Check internet connection
        $testResult = Test-Connection -ComputerName www.google.com -Count 1 -Quiet
        if ($testResult -eq "True") {
            Write-Host "Internet connection is working."
        }
        else {
            Write-Host "Unable to connect to the internet."
        }
    }
    "2" {
        # Display IP config
        $ipAddress = (Get-NetIPConfiguration).IPv4Address.IPAddress
        $defaultGateway = (Get-NetIPConfiguration).IPv4DefaultGateway.NextHop
        Write-Host "IP Address: ${ipAddress}"
        Write-Host "Default Gateway: ${defaultGateway}"
    }
    "3" {
        # Flush DNS cache
        Clear-DnsClientCache
        Write-Host "DNS cache has been flushed."
    }
    default {
        # Invalid selection, try again
        Write-Host "Invalid choice. Please run the script again."
    }
}

$fileName = "document.docx"
switch -Wildcard ($fileName) {
    "*.txt" { Write-Host "Text file" }
    "*.pdf" { Write-Host "PDF" }
    "*.docx" { Write-Host "Word doc" }
    "*.xlsx" { Write-Host "Excel spreadsheet" }
    default { Write-Host "Unknown file type" }
}