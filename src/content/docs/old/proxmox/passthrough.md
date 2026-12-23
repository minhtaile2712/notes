---
title: passthrough
---

# PVE Passthrough

- OVMF (UEFI) supports GOP (Graphics Output Protocol), SeaBIOS (BIOS) does not.
- GOP displays boot-time output on a monitor connected to the passed-through GPU.
- GVT-g: Shared/Mediated: discontinued. GVT-d: Direct Passthrough.
- SR-IOV: Single Root IO Virtualization: Tiger Lake (11th) and later.
- dGPU passthrough succeeds with: q35, OVMF, Primary GPU, All Functions, PCI-Express.
- iGPU passthrough succeeds with: q35, OVMF, Primary GPU.

- `pcie_acs_override=downstream,multifunction`:
  Forces Proxmox to break up PCI devices into separate IOMMU groups
  so we can pass individual devices through to virtual machines.
  - `downstream`: Separates devices behind PCIe switches or bridges into distinct IOMMU groups.
  - `multifunction`: Separates individual functions of a single multi-function PCIe card
    (e.g., audio and video on a GPU) into individual groups

Fix iGPU passthrough on x300+5600g

```sh
# on grub systems (ext4-based Proxmox)
sed -i.bk 's/quiet.*/quiet pcie_acs_override=downstream,multifunction"/' /etc/default/grub
update-grub
# on systemd-boot systems (zfs-based PVE)
sed -i.bk '1 s/$/pcie_acs_override=downstream,multifunction/' /etc/kernel/cmdline
proxmox-boot-tool refresh

# check after reboot
cat /proc/cmdline
```
