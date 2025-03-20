# Conversion Operator Example
# AS
$userInput = Read-Host "(AS) Enter a number"
if ($userInput -as [int]) {
    Write-Host "Good job! You entered a valid number."
}
else {
    Write-Host "Try again! You didn't enter a number."
}

# REGEX
$userInput = Read-Host "(REGEX) Enter a number"
if ($userInput -match '^\d+$') {
    Write-Host "Good job! You entered a valid number."
}
else {
    Write-Host "Try again! You didn't enter a number."
}

# IS
# looks specifically for integer types in comparison (no casting)
$userInput = Read-Host "(IS) Enter a number"
if ($userInput -is [int]) {
    Write-Host "Good job! You entered a valid number."
}
else {
    Write-Host "Try again! You didn't enter a number."
}

# LIKE
$fileName = Read-Host "Enter the name of a file in this format: report_YYYY_MM_DD.xlsx"
if ($fileName -like "report_*.xlsx") {
    Write-Host "Valid report filename."
}
else {
    Write-Host "Invalid report filename. It should be in the format 'report_YYYY_MM_DD.xlsx'"
}

# NOT LIKE
$documentName = Read-Host "Enter the name of a document"
if ($documentName -notLike "*.txt") {
    Write-Host "The document is not a text file."
}
else {
    Write-Host "The document is a text file."
}