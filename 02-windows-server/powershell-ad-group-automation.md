# Active Directory Security Group Automation with PowerShell

## 1. Objective

Automate the creation of Active Directory security groups and assign users
to the appropriate groups based on their department.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Domain Controller | DC01 |
| Operating System | Windows Server 2022 |
| Domain | ad.kstanlab.test |
| User OU | Veyr Inc / Domain Users |
| Group OU | Veyr Inc / Domain Groups |
| Administration Tool | PowerShell |
| Test Users | 30 |

## 3. Implementation

The PowerShell script performs the following operations:

- Retrieves users with a department attribute.
- Identifies unique departments.
- Generates security group names using GG-Department-Users.
- Creates global security groups.
- Checks for existing groups and memberships.
- Assigns users to their corresponding department groups.
- Generates a group membership report.

### Department Discovery

![Department discovery](screenshots/powershell-ad-group-department-discovery.png)

### Automated Group Creation

![Group creation](screenshots/powershell-ad-group-bulk-creation.png)

### Automated Membership Assignment

![Membership assignment](screenshots/powershell-ad-group-bulk-member-assignment.png)

## 4. PowerShell Script

The complete script is available here:

[New-ADDepartmentGroups.ps1](scripts/New-ADDepartmentGroups.ps1)

![PowerShell script](screenshots/powershell-ad-group-automation-script.png)

## 5. Verification and Results

| Security Group | Members |
|---|---:|
| GG-Engineering-Users | 2 |
| GG-Entertainment-Users | 10 |
| GG-Management-Users | 3 |
| GG-Sports-Users | 10 |
| GG-Technology-Users | 5 |
| Total | 30 |

All five security groups contained the expected number of members.

A second script execution detected all existing groups and memberships
without creating duplicates.

![Execution results](screenshots/powershell-ad-group-automation-results.png)

## 6. Skills Demonstrated

- Active Directory administration
- PowerShell scripting and automation
- Global security group management
- Department-based membership assignment
- Duplicate detection and idempotency
- PowerShell objects and reporting

The script adds missing memberships but does not remove outdated
memberships when users change departments.

