# LM5 - Bulk Administration

## Task 1: Analyze CSV Data

- Employee count: 15
- Columns identified: FirstName, LastName, Department, Title, OfficePhone, EmailAddress
- Departments identified: Executive, Finance, HR, IT, Marketing, Operations

The CSV initially imported incorrectly because each row was enclosed in quotation marks. I corrected the formatting in PowerShell and successfully imported all 15 employees.

## Task 2: Create User Accounts

- Accounts created: 15
- Commands used: Import-Csv, ConvertTo-SecureString, New-ADUser, Get-ADUser.
- Errors encountered: No errors appeared during account creation.

All 15 employee accounts were created in their correct departmental OUs and enabled with temporary passwords.

## Task 3: Assign Group Memberships

- Groups used: IT_Users, HR_Users, Finance_Users, Marketing_Users, Operations_Users, Executive_Users.
- Number of users assigned: 15
- Commands used: Add-ADGroupMember, Get-ADPrincipalGroupMembership.

All 15 employees were added to their correct department security groups based on the CSV data. I verified the group memberships in Active Directory.

## Task 4: Update Existing User Accounts

- Number of users updated: 10
- Fields modified: Department, Title, OfficePhone
- Commands used: Import-Csv, Get-ADUser, Set-ADUser.
- Errors encountered: One username in the CSV was incorrect. I corrected pking5 to pking15 before updating.

All 10 employee accounts were successfully updated and verified in Active Directory.

