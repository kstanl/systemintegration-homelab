
# Centralized Software Deployment Using Group Policy

## 1. Objective

Configure centralized software deployment using Group Policy
to manage applications on domain-joined Windows clients.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Domain Controller | DC01 |
| Server OS | Windows Server 2022 |
| Domain | ad.kstanlab.test |
| Client | CLIENT01 |
| Client OS | Windows 11 Pro |
| Client OU | KstanLab / Workstations |
| Deployment Method | Group Policy Software Installation |
| Package Format | MSI |
| Local Directory | `C:\software` |
| Network Share | `\\DC01\software` |

## 3. Implementation

### Software Distribution Share

MSI installation packages were stored in a centralized
network share on DC01.

![Software Distribution Share](screenshots/gpo-software-share.png)

### Group Policy Configuration

Software packages were configured under:

Computer Configuration > Policies > Software Settings >
Software Installation

The Firefox package was configured as Assigned using
its UNC network path.

![Software Package](screenshots/gpo-software-package.png)

The Firefox GPO was linked at the domain level with
Authenticated Users as the security filter.

![GPO Scope](screenshots/gpo-software-link.png)

### Permissions

Share permissions were configured with Read access for
Authenticated Users and Domain Users.

Share and NTFS permissions were inspected using:

```powershell
Get-SmbShareAccess -Name "software"
icacls C:\software
```

![Permission Verification](screenshots/gpo-software-permissions-verification.png)



## 4. Verification

Applied computer policies were verified on CLIENT01 using:

```powershell
gpresult /r /scope computer
```

![Applied Group Policies - Part 1](screenshots/gpo-software-policy-result-01.png)

![Applied Group Policies - Part 2](screenshots/gpo-software-policy-result-02.png)

All four software deployment GPOs were listed under
Applied Group Policy Objects.

| Application | Version | GPO Applied | Installed |
|---|---|---|---|
| 7-Zip | 17.01 | Yes | Yes |
| Google Chrome | 158.0.8127.108 | Yes | Yes |
| Mozilla Firefox | 161.0.1 | Yes | Yes |
| VLC Media Player | 3.0.24 | Yes | Yes |


## 5. Results and Skills Demonstrated

Four software deployment policies were verified on CLIENT01,
and all four applications were present.

Skills demonstrated:

- Group Policy administration
- Centralized MSI software deployment
- SMB share configuration


