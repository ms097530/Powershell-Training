$userInput = Read-Host "Enter a date (YYYY-MM-DD)"

if ($userInput -is [string]) {
    Write-Host "Great, you entered a string!"
    # * other wildcards:
    # * * - 0 or more characters
    # * ? - 1 character 
    if ($userInput -like "????-??-??") {
        # ** must use -match for regex - not -like
        # if ($userInput -match '^[\d]{4}-[\d]{2}-[\d]{2}$') {
        Write-Host "I'm so glad you can follow directions!"
    }
    else {
        Write-Host "... son of a..."
    }
}
else {
    Write-Host "What were you thinking not entering a string?!"
}

