$passwordLength = 8
$numNumbers = 1
$numAttempts = 0
$maxAttempts = 3
$validPassword = $false

do {
    $inputPw = Read-Host "Enter a password with at least $passwordLength characters and at least $numNumbers number(s)"

    if ($inputPw.Length -ge $passwordLength -and $inputPw -match "\d") {
        $validPassword = $true
    }
    else {
        $numAttempts++
        Write-Host "Attempts remaining: $($maxAttempts - $numAttempts)"
    }
    
} until ($numAttempts -ge $maxAttempts -or $validPassword)

if ($numAttempts -ge $maxAttempts) {
    Write-Host "Maximum attempts reached. Exiting."
}
else {
    Write-Host "Password accepted."
}