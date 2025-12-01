$ErrorActionPreference = 'Stop'

# Define the path to the config file
$configFile = ".\Desktop\app_config.txt"

# Define new content for config file
$newContent = "This slightly different content for the configuration file for the My_Awesome_App app"

# Attempt to back up the existing config file
Write-Host "Backing up existing config file..."
Copy-Item -Path $configFile -Destination .\Desktop\App_Backups\nonexistent\dir

# Modify the configuration file
Write-Host "Modifying configuraiton file..."
Set-Content -Path $configFile -Value $newContent

Write-Host "Done!"