---
title: opnsense
---

# OPNsense

Keywords: firewall, router

https://docs.opnsense.org/manual/install.html

Mem 4GB, CPU 2C, Disk 40GB

1st nic: external switch vmbr1
2nd nic: internal switch vmbr0

Start configuration importer: no
Start manual interface assignment: yes
Configure LAGGs: no
Configure VLANs: no
WAN interface: vtnet0
LAN interface: vtnet1
Optional interface: no

Choose ZFS

## Tasks

### Change LAN IP

- Firstly, change LAN interface IP and save but not apply.
- Go to Services > ISC DHCPv4 > LAN, change range accordingly and save.
- Go back to Interfaces > LAN, hit apply.
