
# Active Directory User Provisioning with PowerShell

## 1. Objective

The objective of this lab is to automate the creation of Active Directory user accounts using PowerShell instead of manually creating accounts through Active Directory Users and Computers (ADUC).

This exercise demonstrates practical skills in Windows Server administration, PowerShell scripting, identity management, troubleshooting and account verification.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Hypervisor | KVM/QEMU |
| Host operating system | Ubuntu Linux |
| Domain controller | DC01 |
| Server operating system | Windows Server 2022 |
| Client computer | CLIENT01 |
| Client operating system | Windows 11 Pro |
| Active Directory domain | ad.kstanlab.test |
| NetBIOS domain | KSTANLAB |
| Domain controller IP | 192.168.122.20 |
| Scripting language | PowerShell |

## 3. Organizational Unit

The user account was created in the Domain Users organizational unit under Veyr Inc.

Distinguished Name:

```text
OU=Domain Users,OU=Veyr Inc,DC=ad,DC=kstanlab,DC=test
```

The following command was used to identify the available organizational units and their distinguished names:

```powershell
Get-ADOrganizationalUnit -Filter * |
    Select-Object Name, DistinguishedName
```

## 4. PowerShell Script

The script collects user information interactively,
generates a username, collects a password securely,
and creates the user account in Active Directory.

[View the complete PowerShell script](scripts/New-LabADUser.ps1)

### Username Generation

```powershell
$username = "$firstname.$lastname".ToLower()
```

The script combines the first name and last name,
separates them with a period, and converts the result
to lowercase.

Example:

- First name: Michael
- Last name: Schneider
- Generated username: michael.schneider

### Secure Password Input

```powershell
$password = Read-Host "Enter password" -AsSecureString
```

The password is collected as a SecureString instead of
being stored as plaintext in the script.

### Parameter Splatting

A PowerShell hashtable stores the parameters required
by the New-ADUser cmdlet.

The hashtable is passed to the cmdlet using splatting:

```powershell
New-ADUser @userParams -ErrorAction Stop
```

Splatting improves script readability and reduces
the need for line-continuation characters.

### Account Configuration

| Parameter | Purpose |
|---|---|
| Name | Active Directory object name |
| GivenName | User's first name |
| Surname | User's last name |
| DisplayName | User's display name |
| SamAccountName | Traditional Windows logon name |
| UserPrincipalName | Domain-based logon name |
| AccountPassword | Account password |
| Path | Target organizational unit |
| Enabled | Enables the user account |
| ChangePasswordAtLogon | Controls forced password change |

For this lab, ChangePasswordAtLogon was set to $false.
This is a lab-specific configuration and not a general
recommendation for production environments.

### Screenshot: PowerShell Script

![PowerShell AD user creation script](screenshots/powershell-ad-user-creation-script.png)

## 5. Troubleshooting

During the implementation, several PowerShell errors
were encountered and corrected.

| Problem | Cause | Solution |
|---|---|---|
| Path parameter not recognized | Incorrect multiline command structure | Used parameter splatting |
| ChangePasswordAtLogon not recognized | Incorrect multiline command structure | Included the parameter in the hashtable |
| Boolean parameter binding error | Numeric values used for Boolean parameters | Used $true and $false |
| ErrorAction parameter error | Incorrect spelling and missing whitespace | Corrected the parameter syntax |
| Invalid AD property | Misspelled pwdLastSet | Corrected the property name |

These errors demonstrated the importance of correct
PowerShell syntax, parameter types, whitespace and
attribute names.

## 6. Active Directory Account Verification

The following command was used to verify that the
user account existed in Active Directory:

```powershell
Get-ADUser -Identity michael.schneider
```

### Account Details

| Property | Result |
|---|---|
| Name | Michael Schneider |
| SamAccountName | michael.schneider |
| UserPrincipalName | michael.schneider@ad.kstanlab.test |
| Enabled | True |
| Organizational Unit | Domain Users, Veyr Inc |

### Password Verification

```powershell
Get-ADUser -Identity michael.schneider -Properties pwdLastSet |
    Select-Object Name, Enabled, pwdLastSet
```

The pwdLastSet attribute returned a nonzero value,
confirming that a password had been set and that an
immediate password change was not required by this
attribute.

Normal domain password policies still apply.

### Screenshot: Account Verification

![Active Directory account verification](screenshots/powershell-ad-user-verification.png)

## 7. Windows Client Authentication

The newly created user account was tested on CLIENT01,
a Windows 11 Pro computer joined to the Active Directory
domain.

Logon account:

```text
michael.schneider@ad.kstanlab.test
```

The user successfully signed in to the Windows client.

Additional commands for verifying the current domain
identity and computer name are:

```powershell
whoami
hostname
$env:USERDNSDOMAIN
```

### Screenshot: Client Logon

![Successful Windows client logon](screenshots/powershell-ad-user-client-logon.png)


## 8. Results

| Task | Status |
|---|---|
| PowerShell user creation | Successful |
| Automatic username generation | Successful |
| Organizational unit placement | Verified |
| Account activation | Verified |
| Password configuration | Verified |
| Windows client logon | Successful |
| Screenshot documentation | Completed |

## 9. Skills Demonstrated

- Windows Server administration
- Active Directory Domain Services
- PowerShell scripting
- Variables and string manipulation
- Hashtables and parameter splatting
- Secure password collection
- User account provisioning
- Organizational unit administration
- PowerShell troubleshooting
- Domain user authentication
- Technical documentation

## 10. Conclusion

This lab demonstrates how PowerShell can simplify
Active Directory user administration by automating
repetitive account creation tasks.

The user account was successfully created, verified
in Active Directory, and used to sign in to a
domain-joined Windows client.


