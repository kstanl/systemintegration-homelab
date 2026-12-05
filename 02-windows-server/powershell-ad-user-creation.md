
# Active Directory User Provisioning with PowerShell

## 1. Objective

Automate Active Directory user account creation using PowerShell,
verify account properties and test authentication on a domain-joined
Windows client.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Hypervisor | KVM/QEMU |
| Host OS | Ubuntu Linux |
| Domain Controller | DC01 - Windows Server 2022 |
| Client | CLIENT01 - Windows 11 Pro |
| Domain | ad.kstanlab.test |
| DC IP Address | 192.168.122.20 |
| Target OU | Veyr Inc / Domain Users |

## 3. Implementation

The PowerShell script performs the following tasks:

- Collects user information interactively.
- Generates usernames using the firstname.lastname format.
- Collects passwords securely using SecureString.
- Stores account parameters in a hashtable.
- Creates user accounts using parameter splatting.
- Verifies the created accounts.

[View PowerShell Script](scripts/New-LabADUser.ps1)

### Username Generation

```powershell
$username = "$firstname.$lastname".ToLower()
```

### Secure Password Input

```powershell
$password = Read-Host "Enter password" -AsSecureString
```

### Account Creation

```powershell
New-ADUser @userParams -ErrorAction Stop
```

Target Organizational Unit:

```text
OU=Domain Users,OU=Veyr Inc,DC=ad,DC=kstanlab,DC=test
```

![PowerShell script](screenshots/powershell-ad-user-creation-script.png)

## 4. Troubleshooting

| Issue | Solution |
|---|---|
| Unrecognized multiline parameters | Used parameter splatting |
| Boolean parameter errors | Used $true and $false |
| Incorrect ErrorAction syntax | Corrected spelling and whitespace |
| Invalid AD attribute | Corrected pwdLastSet spelling |

## 5. Verification

### Active Directory Account

```powershell
Get-ADUser -Identity michael.schneider
```

```powershell
Get-ADUser -Identity michael.schneider -Properties pwdLastSet |
    Select-Object Name, Enabled, pwdLastSet
```

| Property | Result |
|---|---|
| Name | Michael Schneider |
| Username | michael.schneider |
| UPN | michael.schneider@ad.kstanlab.test |
| Account enabled | True |
| OU placement | Verified |
| Password configuration | Verified |

The pwdLastSet attribute returned a nonzero value.
ChangePasswordAtLogon was disabled for this lab.
Normal domain password policies still apply.

![Account verification](screenshots/powershell-ad-user-verification.png)

### Client Authentication

Successfully signed in to CLIENT01 using the newly created
domain account.

![Client authentication](screenshots/powershell-ad-user-client-logon.png)

## 6. Results and Skills Demonstrated

- Automated Active Directory user provisioning.
- PowerShell variables, hashtables and parameter splatting.
- Secure password collection.
- Organizational Unit management.
- PowerShell troubleshooting.
- Account verification and domain authentication.

**Result:** User account successfully created, verified and tested.

**Next step:** Bulk user provisioning using PowerShell and CSV files.

