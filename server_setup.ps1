# 1. Create a new directory named "MyAwesomeAppData"
New-Item MyAwesomeAppData -ItemType Directory

# 2. Create a Configuration text file and write content
New-Item -Path "MyAwesomeAppData\config.txt" -ItemType File
# Add content to config.txt
Add-Content -Path "MyAwesomeAppData\config.txt" -Value "Hello, this is a configuration file for the MyAwesomeApp app"

# 3. Verify that the directory was created:
Get-ChildItem MyAwesomeAppData
# 4. Verify that the content was added:
Get-Content -Path "MyAwesomeAppData\config.txt"