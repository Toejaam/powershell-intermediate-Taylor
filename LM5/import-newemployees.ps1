
# Import employee information from the CSV
$csv = Get-Content "C:\Users\student\Downloads\new-employees.csv.txt" | ForEach-Object { $_.Trim('"') }
$employees = $csv | ConvertFrom-Csv

# Set the temporary password
$password = ConvertTo-SecureString "LabPassword123!" -AsPlainText -Force

# Create user accounts and assign group memberships
foreach ($employee in $employees) {

    # Create the username
    $username = ($employee.FirstName.Substring(0,1) + $employee.LastName).ToLower()

    # Create the user account if it does not already exist
    if (-not (Get-ADUser -Filter "SamAccountName -eq '$username'")) {

        New-ADUser `
            -Name "$($employee.FirstName) $($employee.LastName)" `
            -SamAccountName $username `
            -UserPrincipalName "$username@nwtc.local" `
            -GivenName $employee.FirstName `
            -Surname $employee.LastName `
            -EmailAddress $employee.EmailAddress `
            -Department $employee.Department `
            -Title $employee.Title `
            -OfficePhone $employee.OfficePhone `
            -Path "OU=$($employee.Department),OU=Departments,DC=nwtc,DC=local" `
            -AccountPassword $password `
            -Enabled $true `
            -ChangePasswordAtLogon $true
    }

    # Add the user to the department group if needed
    $group = "$($employee.Department)_Users"

    if (-not (Get-ADGroupMember -Identity $group | Where-Object SamAccountName -eq $username)) {
        Add-ADGroupMember -Identity $group -Members $username
    }
}
