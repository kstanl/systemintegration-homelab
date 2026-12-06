
# Bulk Active Directory User Provisioning with PowerShell

## 1. Objective

Automate the creation of multiple Active Directory user accounts
using PowerShell and a CSV file.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Server | DC01 |
| Operating System | Windows Server 2022 |
| Domain | ad.kstanlab.test |
| Target OU | Veyr Inc / Domain Users |
| Scripting Language | PowerShell |
| Input Source | CSV file |
| New Accounts | 30 |

## 3. Implementation

The CSV file contains 30 sample employee records with three
attributes: FirstName, LastName and Department.

The PowerShell script performs the following operations:

1. Imports employee records using Import-Csv.
2. Processes each record using a foreach loop.
3. Generates usernames in firstname.lastname format.
4. Checks for existing Active Directory accounts.
5. Defines account properties using a hashtable.
6. Creates accounts using New-ADUser and parameter splatting.
7. Verifies the results using Get-ADUser.

All new accounts are disabled initially and have no assigned
passwords.

### CSV Import

![CSV Import](screenshots/powershell-bulk-ad-csv-import.png)

### Username Generation

![Username Generation](screenshots/powershell-bulk-ad-username-generation.png)

### Account Creation Preview

The WhatIf parameter was used to preview account creation
before modifying Active Directory.

![Account Creation Preview](screenshots/powershell-bulk-ad-creation-preview.png)

## 4. Troubleshooting and Validation

The initial CSV import produced a missing-header warning.
Correcting the CSV structure resolved the issue.

Input validation was tested to identify missing employee
information before account creation.

![Input Validation](screenshots/powershell-bulk-ad-input-validation.png)

## 5. Verification

All 30 new accounts were successfully created and verified
using PowerShell and Active Directory Users and Computers.

The script was executed again to test duplicate detection.
All 30 existing accounts were detected and skipped.

![Duplicate Detection](screenshots/powershell-bulk-ad-duplicate-detection.png)

| Verification | Result |
|---|---|
| Accounts created | 30 |
| Previously existing accounts | 6 |
| Total accounts in target OU | 36 |
| Duplicate accounts created | 0 |
| New accounts enabled | No |
| Errors during provisioning | 0 |

## 6. Skills Demonstrated

- Bulk Active Directory user provisioning
- CSV data import and processing
- PowerShell variables and foreach loops
- Hashtable creation and parameter splatting
- Duplicate account detection
- Safe change previews using WhatIf
- Active Directory account verification

### Project Files

- [PowerShell Script](scripts/New-BulkADUsers.ps1)
- [Sample Employee Data](scripts/users.csv)

