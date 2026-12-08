Get-ADUser -Filter * -Properties Department |
Select-Object Name, Department, Enabled |
Export-Csv lm5-user-accounts.csv -NoTypeInformation