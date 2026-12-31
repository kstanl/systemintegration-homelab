# Enterprise File Server

## Overview

This project implements a central file server for three departments in an Active Directory environment.

The server provides secure file access, automatic network drive mapping and storage management.

## Server Configuration

| Component | Configuration |
|---|---|
| Hostname | FS01 |
| Operating system | Windows Server 2022 |
| Hypervisor | Proxmox VE |
| CPU | 2 vCPUs |
| RAM | 4 GiB |
| System disk | 50 GiB |
| Data disk | 20 GiB |
| IP address | 192.168.122.30 |
| Domain | ad.kstanlab.test |

## Implementation

- Join FS01 to Active Directory.
- Configure dedicated data storage.
- Manage access through the AGDLP group model.
- Configure NTFS and SMB share permissions.
- Map network drives through Group Policy.
- Apply storage quotas with File Server Resource Manager (FSRM).

## Departmental Shares

| Department | Network path | Drive | Quota |
|---|---|---|---|
| IT | `\\FS01\IT` | I: | 5 GB |
| HR | `\\FS01\HR` | R: | 5 GB |
| Sales | `\\FS01\SALES` | V: | 5 GB |

## Test Results

- Departmental access tests: 9/9 passed.
- Automatic drive mapping tests: 3/3 passed.
- Hard quota configuration: verified.

Each tested employee can access only their assigned departmental share on FS01.

Quota enforcement at the storage limit has not been tested.

## Screenshots

### SMB Shares

![Departmental shares](screenshots/02-fs01-departmental-shares.webp)

### Access Control

![Authorized access](screenshots/03-authorized-access.webp)

![Access denied](screenshots/04-unauthorized-access-denied.webp)

### Automatic Drive Mapping

![Drive mapping](screenshots/05-gpo-automatic-drive-mapping.webp)

### Storage Quotas

![Storage quotas](screenshots/06-departmental-storage-quotas.webp)

## Project Status

Core deployment completed on 31 December 2026.

Backup automation and advanced storage management remain future improvements.
