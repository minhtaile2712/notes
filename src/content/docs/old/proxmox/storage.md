---
title: storage
---

# PVE Storage

- File locations:
  - `/var/lib/vz/template/iso/`: ISO images.
  - `/var/lib/vz/template/cache/`: Container templates.
  - `/var/lib/vz/dump/`: Backups.
- `discard` is helpful for Linux VMs, `ssd` is not.

## Remove swap and reclaim space

```sh
swapoff -a
nano /etc/fstab # comment out swap line
lvremove pve/swap
lvextend -L +8G pve/data
```

## Copy disk images to host

```sh
mkdir -p /mnt/usb
mount /dev/sdb1 /mnt/usb # -t ntfs3
cp /mnt/usb/path/to/image.iso /var/lib/vz/template/iso/
chmod -x /var/lib/vz/template/iso/image.iso
umount /mnt/usb
rmdir /mnt/usb
```
