
# Get the current date and computer name
$date = Get-Date
$computer = $env:COMPUTERNAME

# Create the report file
"Windows Health Check Report" | Out-File .\windows-health-check.txt
"Report run on: $date" | Out-File .\windows-health-check.txt -Append
"Computer Name: $computer" | Out-File .\windows-health-check.txt -Append

# Add service information
"`nServices" | Out-File .\windows-health-check.txt -Append
"========" | Out-File .\windows-health-check.txt -Append

Get-Service |
    Select-Object Status, Name, DisplayName |
    Format-Table -AutoSize |
    Out-String -Width 200 |
    Out-File .\windows-health-check.txt -Append

# Add process information sorted by CPU usage
"`nProcesses (Sorted by CPU)" | Out-File .\windows-health-check.txt -Append
"==========================" | Out-File .\windows-health-check.txt -Append

Get-Process |
    Sort-Object CPU -Descending |
    Select-Object ProcessName, CPU, WorkingSet64 |
    Format-Table -AutoSize |
    Out-String -Width 200 |
    Out-File .\windows-health-check.txt -Append

# Add recent System error events
"`nRecent System Errors" | Out-File .\windows-health-check.txt -Append
"=====================" | Out-File .\windows-health-check.txt -Append

Get-WinEvent -FilterHashtable @{LogName='System'; Level=2} -MaxEvents 5 |
    Select-Object TimeCreated, Id, ProviderName, Message |
    Format-List |
    Out-String -Width 200 |
    Out-File .\windows-health-check.txt -Append

# Add recent System warning events
"`nRecent System Warnings" | Out-File .\windows-health-check.txt -Append
"=======================" | Out-File .\windows-health-check.txt -Append

Get-WinEvent -FilterHashtable @{LogName='System'; Level=3} -MaxEvents 5 |
    Select-Object TimeCreated, Id, ProviderName, Message |
    Format-List |
    Out-String -Width 200 |
    Out-File .\windows-health-check.txt -Append

# Add scheduled tasks that are ready
"`nScheduled Tasks (Ready)" | Out-File .\windows-health-check.txt -Append
"=========================" | Out-File .\windows-health-check.txt -Append

Get-ScheduledTask |
    Where-Object {$_.State -eq "Ready"} |
    Select-Object TaskName, State |
    Format-Table -AutoSize |
    Out-String |
    Out-File .\windows-health-check.txt -Append
