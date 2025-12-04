# Access Denied error
# New-Item -Path "C:\Windows\System32\new_file.txt" -ItemType File

# Locked file error 
# $file = New-Item -Path "Desktop\locked_file.txt" -ItemType File
# $stream = $file.OpenWrite()
# Remove-Item -Path $file.FullName -Force
# $stream.Close()

# Item not found
# Get-Content -Path "C:\non_existent_file.txt"

try {
    Invoke-WebRequest -Uri "http://nonexistent.website.com" 
}
# catching a specific type of exception
catch [System.Net.WebException] {
    Write-Host "Caught a WebException: $($_.Exception.Message)" -ForegroundColor Red
}
catch {
    Write-Host "Caught a general exception: $($_.Exception.Message)" -ForegroundColor Yellow
}