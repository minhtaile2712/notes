---
title: pbs
---

# PBS (Proxmox Backup Server)

PBS Web Interface: Dashboard > Show Fingerprint, copy

Proxmox VE Web Interface: Datacenter -> Storage

Add and select Proxmox Backup Server. root@pam

Move

```sh
systemctl stop proxmox-backup-proxy.service proxmox-backup.service
mv /path/to/old-datastore/ /path/to/new-datastore/
nano /etc/proxmox-backup/datastore.cfg
systemctl start proxmox-backup-proxy.service proxmox-backup.service
```
