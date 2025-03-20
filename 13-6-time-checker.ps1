# * Test values
# weekly meeting
$date = [DateTime]::new(2025, 01, 08, 14, 30, 0)
# normal work time
$date = [DateTime]::new(2025, 01, 07, 10, 0, 0)
# outside work hours
$date = [DateTime]::new(2025, 01, 07, 17, 0, 1)

# * Variables
$date = Get-Date
# $daysofweek = 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'
# $isWeekday = $date.DayOfWeek -in $daysofweek
$isWeekday = $date.DayOfWeek -ge 1 -and $date.DayOfWeek -le 5
$isBusinessHours = $date.Hour -ge 9 -and $date.TimeOfDay -le 17

# * Test output
# Write-Host $date
# Write-Host ([Int32]($date.DayOfWeek))
# ? shows comparison of DayOfWeek to int works
# Write-Host ($date.DayOfWeek -eq 2)
# Write-Host $date.TimeOfDay
# Write-Host $isWeekday
# Write-Host $date.Hour
# Write-Host $isBusinessHours
# Write-Host ($date | Get-Member)


if ($date.DayOfWeek -eq "Wednesday" -and ($date.Hour -ge 14 -and $date.Hour -le 15)) {
    Write-Host "Team meeting time."
}
elseif ($isWeekday -and $isBusinessHours) {
    Write-Host "It's working time!"
}
elseif (!$isWeekday -or !$isBusinessHours) {
    Write-Host "Party time!"
}