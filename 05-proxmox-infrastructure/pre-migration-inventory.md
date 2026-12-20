# Proxmox Pre-Migration Inventory

**Date:** 20 December 2026  
**Status:** Inventory completed

## Objective

Inspect and document the existing KVM/libvirt infrastructure before migrating to a dedicated Proxmox VE server.

## 1. Physical Infrastructure

| Component | Source Host | Destination Host |
|---|---|---|
| Hardware | Lenovo IdeaPad Slim 3 | Dell OptiPlex 7090 Tower |
| Operating system | Ubuntu 26.04 LTS | Proxmox VE (planned) |
| Virtualization | KVM/QEMU and Libvirt | KVM/QEMU |
| RAM | 12 GiB | 16 GB |
| Storage | 1 TB SSD | 256 GB SSD |
| Processor | AMD | Intel Core i5-10500 |

## 2. Virtual Machine Inventory

| VM | Operating System | vCPUs | Original RAM | Machine Type |
|---|---|---|---|---|
| DC01 | Windows Server 2022 | 4 | 4 GiB | Q35 |
| CLIENT01 | Windows 11 Pro | 4 | 4 GiB | Q35 |
| srv-linux01 | Ubuntu Server | 4 | 4 GiB | i440fx |

## 3. Virtual Storage Inventory

| VM | Disk | Capacity |
|---|---|---|
| DC01 | dc01.qcow2 | 60 GiB |
| DC01 | dc01-data.qcow2 | 20 GiB |
| DC01 | dc01-backup.qcow2 | 30 GiB |
| CLIENT01 | CLIENT01.qcow2 | 64 GiB |
| srv-linux01 | kstan-server.qcow2 | 50 GiB |
| srv-linux01 | srv-linux01-data.qcow2 | 10 GiB |
| Total | Six virtual disks | 234 GiB |

All virtual hard disks use the QCOW2 format.

## 4. Network Configuration

| Property | Configuration |
|---|---|
| Virtual network | default |
| Bridge | virbr0 |
| Network mode | NAT |
| Subnet | 192.168.122.0/24 |
| Gateway | 192.168.122.1 |
| Domain | ad.kstanlab.test |
| Domain controller | 192.168.122.20 |
| DNS server | DC01 |
| DHCP server | DC01 |
| Network adapters | VirtIO |

The planned migration will preserve the private lab subnet and isolate the Active Directory DHCP service from the physical home network.

## 5. Configuration Export

The virtual machine and network configurations were exported using virsh.

```bash
sudo virsh -c qemu:///system dumpxml dc01 --inactive > dc01.xml
sudo virsh -c qemu:///system dumpxml CLIENT01 --inactive > CLIENT01.xml
sudo virsh -c qemu:///system dumpxml srv-linux01 --inactive > srv-linux01.xml
sudo virsh -c qemu:///system net-dumpxml default > network-default.xml
```

The exported configurations are stored outside the public GitHub repository.

## 6. Firmware and Hardware Compatibility

- CLIENT01 uses UEFI firmware and a virtual TPM 2.0.
- DC01 and srv-linux01 appear to use legacy BIOS firmware.
- All six virtual hard disks use the VirtIO bus.
- Existing MAC addresses should be preserved where appropriate.
- UEFI variables and TPM state require separate backup.

## 7. Snapshot and Disk Inspection

The following tools were used:

```bash
virsh snapshot-list
virsh domblklist
virsh domblkinfo
qemu-img info --backing-chain
qemu-img check
```

### Results

- No registered virtual machine snapshots.
- No backing file dependencies were found on the inspected disks.
- CLIENT01 initially reported 158 QCOW2 metadata errors.
- The errors were repaired on a separate recovery copy.
- All six working virtual disks subsequently passed their metadata integrity checks.

The CLIENT01 recovery procedure is documented separately.

## 8. Migration Requirements

- Preserve the existing Active Directory environment.
- Create an Active Directory system state backup.
- Create and verify independent virtual machine backups.
- Preserve compatible firmware and virtual hardware settings.
- Configure isolated networking and NAT.
- Verify infrastructure services after migration.

## 9. Conclusion

The pre-migration inventory identified the existing infrastructure, storage requirements and hardware compatibility considerations. It also detected virtual disk metadata corruption before migration.

CLIENT01 was successfully recovered and passed functional verification.

Independent backups and destination host validation remain necessary before migration.

## 10. Practical Evidence

### Configuration Export

![VM configuration export](screenshots/proxmox-pre-migration-config-export.png)

### Snapshot Inspection

![Snapshot inventory](screenshots/proxmox-pre-migration-snapshot-inventory.png)

### Virtual Disk Integrity

![Virtual disk integrity checks](screenshots/proxmox-pre-migration-final-disk-integrity.png)

![Additional disk integrity checks](screenshots/proxmox-pre-migration-final-disk-integrity2.png)

