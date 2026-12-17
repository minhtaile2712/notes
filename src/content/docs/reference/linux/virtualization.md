---
title: Virtualization
---

qemu-system-x86_64

https://www.qemu.org/docs/master/system/invocation.html \
https://manpages.debian.org/testing/qemu-system-x86/qemu-system-x86_64

## Snapshot on Fedora btrfs

```sh
cp --reflink=always /var/lib/libvirt/images/your-vm.qcow2 /var/lib/libvirt/images/your-vm-backup.qcow2
# now to roll back, remove your-vm.qcow2 or rename it to something else to keep then run
cp --reflink=always /var/lib/libvirt/images/your-vm-backup.qcow2 /var/lib/libvirt/images/your-vm.qcow2
```

## Setup

```sh
sudo dnf install virt-manager
sudo usermod -aG libvirt $USER

# reboot or run the following commands
sudo systemctl start virtqemud
sudo systemctl start virtstoraged
sudo systemctl start virtnetworkd
sudo virsh net-list --all
```

```sh
# File/Add Connection..., Hypervisor: QEMU/KVM user session
# ~/.local/share/libvirt/images
# ~/.config/libvirt
```

If use custom path (other than `/var/lib/libvirt/images`) for images on Fedora, run this:

```sh
# add rule
sudo semanage fcontext -a -t virt_image_t '/mnt/data/vm-images(/.*)?'
# verify rule
sudo semanage fcontext -l | grep /mnt/data/vm-images

# trigger a relabel for existing files
# run this at least once for the dir itself
sudo restorecon -Rv /mnt/data/vm-images

# verify labels
ls -laZ /mnt/data/vm-images
ls -ldZ /mnt/data/vm-images # directory itself
```

## Usage

### Create new VM

Check networking by `sudo virsh net-list --all`.
Move ISOs to `/var/lib/libvirt/images` before using them.

## Storage

### Expand VM disk, linux disk

On the host

```sh
virsh shutdown tmt-vm-d12

DISK=/var/lib/libvirt/images/tmt-vm-d12.qcow2
# sudo qemu-img info $DISK
sudo qemu-img resize $DISK 128G
# sudo qemu-img info $DISK

virsh start tmt-vm-d12

```

Inside the VM

```sh
sudo fdisk /dev/vda
### run these
d        # delete partition 2
n        # new partition 2
<Enter>  # default for start (MUST be the same as old start!)
<Enter>  # default for end (use full disk)
<No>     # Keep ext4 signature
w        # write changes
###
sudo reboot

sudo resize2fs /dev/vda2
df -h / # verify
```

## Snapshot

Use external

## Networking

```sh
sudo virsh net-list --all

sudo virsh net-start default
# sudo virsh net-destroy default

sudo virsh net-autostart default
# sudo virsh net-autostart default --disable
```

## autostart VM

`Virtual Machine Manager` > Double-click the VM
`View` > `Details` > `Boot Options` (left-hand sidebar) > Start on boot > Switch tab to apply

Or

```sh
# virsh list --all
virsh autostart vm-name
# virsh list --all --autostart
```
