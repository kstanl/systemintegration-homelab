# QCOW2 Virtual Disk Recovery

**Date:** 20 December 2026  
**Affected VM:** CLIENT01  
**Operating system:** Windows 11 Pro  
**Status:** Resolved

## 1. Incident Description

During the pre-migration inspection for Proxmox VE, the CLIENT01 virtual disk reported 158 QCOW2 metadata errors.

The reference count structure contained inconsistencies that could cause data corruption during subsequent write operations.

## 2. Initial Diagnosis

The virtual machine was switched off before the disk inspection.

```bash
sudo qemu-img info --backing-chain /var/lib/libvirt/images/CLIENT01.qcow2
sudo qemu-img check /var/lib/libvirt/images/CLIENT01.qcow2
```

The inspection identified:

- 158 reported metadata errors.
- Incorrect cluster reference counts.
- An unclean disk shutdown indicator.
- Lazy reference counting enabled.
- No backing file dependencies.

The exact cause of the corruption could not be confirmed.

## 3. Recovery Strategy

A three-copy recovery strategy was implemented to protect the original disk.

| Disk | Purpose |
|---|---|
| CLIENT01.qcow2 | Original damaged disk |
| CLIENT01-recovery.qcow2 | Repaired recovery master |
| CLIENT01-repaired.qcow2 | Working disk for functional testing |

The original disk remained unchanged during the repair.

## 4. Disk Recovery

A sparse recovery copy was created and verified using `cmp`.

```bash
sudo cp --sparse=always --reflink=never \
/var/lib/libvirt/images/CLIENT01.qcow2 \
CLIENT01-recovery.qcow2

sudo cmp /var/lib/libvirt/images/CLIENT01.qcow2 \
CLIENT01-recovery.qcow2
```

The recovery copy was repaired using:

```bash
sudo qemu-img check -r all CLIENT01-recovery.qcow2
```

QEMU rebuilt the reference count structure and reported 79 repaired corruptions.

An independent consistency check confirmed that no metadata errors remained.

```bash
sudo qemu-img check CLIENT01-recovery.qcow2
```

## 5. UEFI and TPM State Preservation

The existing UEFI variables and virtual TPM 2.0 state were backed up before changing the VM configuration.

The backups were verified using `cmp` and `diff`.

Sensitive firmware and TPM files are stored outside the public repository.

## 6. Virtual Machine Reconfiguration

A separate working copy of the repaired disk was created and verified.

The CLIENT01 libvirt configuration was edited using:

```bash
sudo EDITOR=vim virsh -c qemu:///system edit CLIENT01
```

The original disk source was replaced with:

```xml
<source file='/var/lib/libvirt/images/CLIENT01-repaired.qcow2'/>
```

The new disk attachment was verified using:

```bash
sudo virsh -c qemu:///system domblklist CLIENT01 --inactive --details
```

## 7. Functional Verification

CLIENT01 successfully started using the repaired virtual disk.

The following Windows commands were used to verify filesystem integrity, encryption status and Active Directory connectivity.

```powershell
chkdsk C: /scan
manage-bde -status C:
Resolve-DnsName ad.kstanlab.test
nltest /dsgetdc:ad.kstanlab.test
Test-ComputerSecureChannel -Verbose
```

## 8. Recovery Results

| Verification | Result |
|---|---|
| QCOW2 metadata errors before repair | 158 |
| QCOW2 metadata errors after repair | 0 |
| Windows boot | Successful |
| Windows login | Successful |
| NTFS filesystem scan | No problems found |
| BitLocker protection | Off |
| DNS resolution | Successful |
| Domain controller discovery | Successful |
| Active Directory secure channel | True |
| Original disk | Preserved |

## 9. Lessons Learned

- Inspect virtual disk integrity before infrastructure migration.
- Never attempt a risky repair on the only available disk copy.
- Verify recovery copies before modifying them.
- Preserve UEFI and TPM state when recovering Windows virtual machines.
- Verify both disk metadata and guest operating system functionality.
- Maintain independent backups on separate physical storage.

## 10. Conclusion

CLIENT01 was successfully recovered without reinstalling Windows or rejoining the Active Directory domain.

The repaired virtual disk passed metadata, filesystem and domain connectivity checks.

The original disk and recovery master remain available. Independent backups and destination compatibility checks are required before the Proxmox migration.

## 11. Practical Evidence

### Recovery Copy Verification

![Recovery copy verification](screenshots/proxmox-client01-recovery-copy.png)

### QCOW2 Repair Verification

![Disk repair verification](screenshots/proxmox-client01-disk-repair-verification.png)

### UEFI and TPM Backup

![Firmware backup verification](screenshots/proxmox-client01-firmware-backup.png)

### Repaired Disk Attachment

![Repaired disk attachment](screenshots/proxmox-client01-repaired-disk-attachment.png)

### Successful Windows Boot

![Windows recovery boot](screenshots/proxmox-client01-recovery-boot-success.png)

### Windows Filesystem and BitLocker Verification

![Filesystem verification](screenshots/proxmox-client01-filesystem-verification.png)

### Active Directory Connectivity

![Domain connectivity verification](screenshots/proxmox-client01-domain-connectivity-verification.png)

### Active Directory Secure Channel

![Secure channel verification](screenshots/proxmox-client01-secure-channel-verification.png)

