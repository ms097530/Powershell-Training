$logFilePath = "$(Get-Date -Format 'yyyyMMdd_HHmmss')_SFC_Report.txt"

Write-Host "Running System File Checker. This may take some time..." -ForegroundColor Cyan
sfc /scannow

# Interpret the exit code
$interpretation = switch ($LASTEXITCODE) {
    0 { "All good in the hood" }
    1 { "SFC could not perform the requested operation. Please check the log for details." }
    2 { "SFC performed repairs. Please reboot the system." }
    4 { "SFC could not perform the requested operation. A reboot is required." }
    Default { "Unexpected exit code: $LASTEXITCODE. Please check the log file." }
}

# Generate the report
$report = @"
SFC Scan Report
Date: $(Get-Date)
Exit Code: $LASTEXITCODE
Interpretation: $interpretation
"@

# Display the report and save it to the log file
# Tee-Object stores output in file or variable and also sends it down the pipeline
# If Tee-Object is last in pipeline, output is sent to console
$report | Tee-Object $logFilePath

Write-Host "`nDetailed report saved to $logFilePath" -ForegroundColor Cyan