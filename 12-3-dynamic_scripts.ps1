# Prompt the user for the application name
$appName = Read-Host "Enter the name of the application"
if ($appName.Trim() -eq "") {
    $appName = "MyAwesomeApp"
}
$appDataDir = "${appName}_Data"
$message = Read-Host "Enter message"


# 1. Create a new directory named "MyAwesomeAppData"
# ** NOTE: overwriting existing folder does not delete contents - intentional behavior designed to prevent data loss **
$folderExists = (Get-ChildItem $appDataDir | Measure-Object).Count -ge 1
if ($folderExists) {
    if ((Read-host "Overwrite existing folder?").ToUpper() -eq "Y") {
        New-Item $appDataDir -ItemType Directory -Force
    }
}
else {
    New-Item $appDataDir -ItemType Directory
} 
# 2. Create a Configuration text file and write content
$fileExists = (Get-ChildItem "${appDataDir}\config.txt" | Measure-Object).Count -ge 1
if ($fileExists) {    
    if ((Read-Host "Overwrite existing file?") -eq "Y") {
        New-Item -Path "${appDataDir}\config.txt" -ItemType File -Force
    }
}
else {
    New-Item "$appDataDir\config.txt" -ItemType File -Force
}
# Add content to "config.txt"
Add-Content -Path "${appDataDir}\config.txt" -Value "${message}`n$(Get-Date -Format "f")"
# 3. Verify that the directory was created
Get-ChildItem $appDataDir
#4. Verify that the content was added
Get-Content -Path "${appDataDir}\config.txt"