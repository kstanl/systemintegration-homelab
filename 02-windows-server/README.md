# Windows Server and Active Directory Lab

This section documents the Windows infrastructure in my System Integration Homelab.

## Environment

The lab contains:

- `DC01` - Windows Server 2022 domain controller
- `CLIENT01` - Windows 11 Pro domain client
- Active Directory Domain Services
- DNS
- Active Directory users and security groups
- NTFS and SMB file sharing
- AGDLP-based permission management
- Group Policy
- Windows Server DHCP
- Forward and reverse DNS
- Windows Server storage management
- Windows Server Backup and Restore
- Windows Server monitoring and Event Viewer
- Windows Server remote administration with PowerShell Remoting
- Windows Server maintenance and health verification
- Active Directory user provisioning with PowerShell



Domain:

`ad.kstanlab.test`

## Documentation

### 1. Windows Server Installation

[Windows Server 2022 Installation](installation.md)

Covers:

- KVM/QEMU virtual machine deployment
- VirtIO storage and network drivers
- Windows Server installation
- network configuration
- Windows Update
- baseline verification

### 2. Active Directory

[Active Directory Domain Services](active-directory.md)

Covers:

- AD DS installation
- forest and domain creation
- DNS
- Organizational Units
- domain users
- security groups
- AGDLP group nesting
- Windows 11 domain join
- domain authentication

### 3. File Sharing

[SMB File Sharing and Permissions](file-sharing.md)

Covers:

- NTFS permissions
- SMB share permissions
- Active Directory group-based authorization
- client access testing
- create, write, and delete verification


### 4. Group Policy

[Group Policy](group-policy.md)

Covers:

- workstation security policy
- Windows Defender Firewall policy
- user restrictions
- OU-based GPO linking
- client-side policy verification

### 5. DHCP

[Windows Server DHCP](dhcp.md)

Covers:

- static IPv4 configuration for DC01
- DHCP Server installation and AD authorization
- IPv4 scope configuration
- DHCP options for gateway and DNS
- Windows 11 client lease testing
- APIPA and DHCP troubleshooting
- libvirt bridge troubleshooting

### 6. Storage

[Windows Server Storage](storage.md)

Covers:

- QCOW2 virtual data disk
- VirtIO disk attachment
- GPT partitioning
- NTFS volume configuration
- PowerShell storage verification
- basic storage troubleshooting

### 7. Backup and Restore

[Windows Server Backup and Restore](backup-and-restore.md)

Covers:

- Windows Server Backup installation
- dedicated backup volume
- file-level backup with `wbadmin`
- simulated file deletion
- GUI-based file recovery
- PowerShell recovery verification

### 8. Monitoring and Event Viewer

[Windows Server Monitoring and Event Viewer](monitoring-and-event-viewer.md)

Covers:

- Windows service monitoring
- Event Viewer System logs
- event filtering and Event IDs
- PowerShell event queries
- controlled service stop and recovery


### 9. Remote Administration

[Windows Server Remote Administration](remote-administration.md)

Covers:

- Windows Remote Management (WinRM)
- TCP port 5985 connectivity testing
- PowerShell Remoting
- remote service monitoring
- authentication and authorization troubleshooting

### 10. Server Maintenance and Health Check

[Windows Server Maintenance and Health Check](server-maintenance.md)

Covers:

- Windows Update and patch management
- post-update service verification
- DNS health testing with `dcdiag`
- domain controller health diagnostics


### 11. Active Directory User Provisioning with PowerShell

[Active Directory User Provisioning with PowerShell](powershell-ad-user-creation.md)

Covers:

- Active Directory PowerShell module
- interactive user account creation
- automatic username generation
- secure password input with SecureString
- PowerShell variables and hashtables
- parameter splatting
- Organizational Unit placement
- PowerShell syntax and parameter troubleshooting
- Active Directory account and password verification
- Windows 11 domain user authentication
- reusable PowerShell scripts

PowerShell script:

[New-LabADUser.ps1](scripts/New-LabADUser.ps1)



### 12. Bulk Active Directory User Provisioning

- Automated the creation of 30 AD user accounts using PowerShell and CSV.
- Implemented automatic username generation and duplicate detection.
- Verified account properties and account status.
- Tested repeated script execution without creating duplicate accounts.

[View Lab Documentation](powershell-bulk-ad-user-creation.md)


## Active Directory Security Group Automation

- Automated department-based security group creation.
- Assigned 30 users to five global security groups.
- Implemented duplicate detection.
- Verified group memberships and repeatable script execution.

[Lab Documentation](powershell-ad-group-automation.md) |
[PowerShell Script](scripts/New-ADDepartmentGroups.ps1)



### 13. Centralized Software Deployment Using Group Policy

- Configured centralized MSI software distribution on DC01.
- Managed software deployment through Group Policy.
- Verified four applied software policies and installed applications.

[View Lab Documentation](gpo-software-deployment.md)






## Current Architecture

```text
                     ad.kstanlab.test

                           DC01
                    192.168.122.20
                  AD DS / DNS / DHCP / SMB
                         │
             ┌───────────┴───────────┐
             │                       │
       Active Directory          \\DC01\IT
             │                       │
             └───────────┬───────────┘
                         │
                      CLIENT01
                    Windows 11 Pro
                         │
                KSTANLAB\anna.zollinger




```

