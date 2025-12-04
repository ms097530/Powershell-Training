param(
    [Parameter(Mandatory = $true)]
    [string]$DriveLetter
)

$logFilePath = "Logs\$(Get-Date -Format 'yyyyMMdd_HHmmss')_chkdsk_$DriveLetter.txt"

# Inform user that scan is starting
Write-Host "Running CHKDSK on drive $DriveLetter. Results will be logged to $logFilePath" -ForegroundColor Green

chkdsk $DriveLetter /scan

# Handle error codes
$interpretation = switch ($LASTEXITCODE) {
    0 { "No errors found. Awesome!" }
    1 { "Errors found. But don't worry, they're fixed!" }
    2 { "Nothing done, as /f was not specified." }
    3 { "Errors not fixed." }
    Default { "Unknown error. Permission to panic granted." }
}

$report = @"
CHKDSK Scan Report
Date: $(Get-Date)
Drive: $DriveLetter
Exit Code: $LASTEXITCODE
Interpretation: $interpretation
"@

Write-Host "Writing report to $logFilePath and console... " -ForegroundColor Yellow
$report | Tee-Object -FilePath $logFilePath