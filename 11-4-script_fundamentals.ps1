# 1. Create a folder called "Backup" on desktop
New-Item -ItemType Directory -Path C:/Users/pc/Desktop/Backup -Force

# 2. Create files inside new folder
New-Item -ItemType File -Path C:/Users/pc/Desktop/Backup/File1.txt, C:/Users/pc/Desktop/Backup/File2.txt, C:/Users/pc/Desktop/Backup/File3.txt -Force

# 3. Add a message
Add-Content -Path C:/Users/pc/Desktop/Backup/File1.txt -Value "Hello World"
Add-Content -Path C:/Users/pc/Desktop/Backup/File2.txt -Value "Bob Dob was here"
Add-Content -Path C:/Users/pc/Desktop/Backup/File3.txt -Value "Blah blah blah"

# 4. List files and contents of new folder
$files = Get-ChildItem C:/Users/pc/Desktop/Backup/*.txt
Write-Output "LOOK HERE: $files"
Write-Output ($files | Measure-Object -Property Name)
Get-Content C:/Users/pc/Desktop/Backup/*.txt