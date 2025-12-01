$num = 0
do {
    Write-Host $num
    $num++
} until ($num -eq 3)

do {
    $result = (Read-Host "Enter a number between 1 and 10") -as [int]
    if ($result -eq $null) {
        Write-Host "Please enter a valid integer." -ForegroundColor Red
    }
    elseif ($result -lt 1 -or $result -gt 10) {
        Write-Host "The number must be between 1 and 10. Please try again." -ForegroundColor Yellow
    }
} until ($result -ge 1 -and $result -le 10)