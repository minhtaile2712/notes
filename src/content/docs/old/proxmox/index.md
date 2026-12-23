---
title: proxmox
---

# Proxmox VE

- https://pve.proxmox.com/wiki/Performance_Tweaks
- Fedora CT need 500MB for update.
- Fedora CT need `ncurses` package for clear command.
- `binutils` package for ar command (for extracting .deb file with `ar -x p.deb`).
- `PackageKit-command-not-found` (restart terminal session to take effect).

## Remove `No valid subscription` dialog

```sh
cd /usr/share/javascript/proxmox-widget-toolkit
cp proxmoxlib.js proxmoxlib.js.bk
nano proxmoxlib.js # Ctrl+Shift+- > 611 Enter > Change condition code to false
systemctl restart pveproxy.service
```

## Fix logging spam on ZFS-based PVE

```sh
echo 'kernel.printk = 4 4 1 7' > /etc/sysctl.d/99-console-loglevel.conf
sysctl --system

# or (NOT TESTED)
nano /etc/pve/lxc/102.conf
# lxc.apparmor.raw: profile rsyslogd { file /run/systemd/journal/dev-log rw, }
pct restart 102
```

## View resolution

```sh
stty size # => 50 160 : 50*16=800, 160*8=1280
cat /sys/class/graphics/fb0/virtual_size # => 1280,800
```

## Install Windows guest

- Choose `x86-64-v3`.
- https://fedorapeople.org/groups/virt/virtio-win/direct-downloads/archive-virtio/?C=M;O=D
  - Storage driver: `vioscsi\w10\amd64`.
  - Network driver: `NetKVM\w10\amd64`.

## Other commands

```sh
qm cloudinit dump 2712 user

# get current configuration of a vm
qm config 100 --current 1
cat /etc/pve/qemu-server/100.conf
```
