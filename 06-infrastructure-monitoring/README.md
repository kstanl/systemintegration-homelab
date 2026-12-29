# Infrastructure Monitoring with Checkmk

## Overview

This project implements centralized infrastructure monitoring with Checkmk Community 2.5.0p24.

The system monitors host availability, resource usage, critical services and backup status.

## Infrastructure

| Host | Operating System | Role |
|---|---|---|
| pveo1 | Proxmox VE 9.3.1 | Hypervisor |
| srv-linux01 | Ubuntu Server 26.04 LTS | Monitoring server |
| dc01 | Windows Server 2022 | Domain controller |
| client01 | Windows 11 Pro | Domain workstation |

## Implementation

- Deploy Linux and Windows monitoring agents.
- Secure agent communication with TLS.
- Monitor Proxmox through its API.
- Monitor Active Directory, DNS and critical Windows services.
- Monitor LVM storage with a custom Bash script.
- Monitor Windows Server Backup with PowerShell.
- Configure email notifications with Postfix and Gmail.
- Create a central monitoring dashboard.
- Test service failure detection and recovery.

## Monitoring Thresholds

| Metric | WARN | CRIT |
|---|---:|---:|
| Filesystem usage | 80% | 90% |
| LVM data usage | 65% | 80% |
| LVM metadata usage | 70% | 85% |
| Volume group reserve | Below 7 GiB | Below 3.5 GiB |
| Backup age | 24 h | 48 h |

## Results

All four hosts report monitoring data. Checkmk detected a controlled service failure and its recovery.

Simulated email notifications worked. Email delivery during the live incident remains unresolved.

## Screenshots

### Infrastructure Overview

![Infrastructure monitoring](screenshots/16-complete-infrastructure-monitoring.webp)

### Proxmox Monitoring

![Proxmox monitoring](screenshots/13-proxmox-service-monitoring.webp)

### Critical Email Notification

![Email notification](screenshots/17-critical-email-notification.webp)

## Resources

- [LVM monitoring script](scripts/check_lvm_thin_pool.sh)
- [Implementation screenshots](screenshots/)
- [Official Checkmk documentation](https://docs.checkmk.com/)
- [Windows backup monitoring script](scripts/check_windows_backup.ps1)

## Project Status

Core deployment completed on 29 December 2026.

**Outstanding tasks:** Backup automation, memory optimization and live notification troubleshooting.
