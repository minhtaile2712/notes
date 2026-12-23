---
title: Virtualization
---

qemu-system-x86_64

https://www.qemu.org/docs/master/system/invocation.html \
https://manpages.debian.org/testing/qemu-system-x86/qemu-system-x86_64

## qemu-system-x86_64

Create a new virtual disk image:

```sh
truncate -s 40G f45g.raw # on btrfs
# qemu-img create -f qcow2 f45g.qcow2 40G # on ext4
```

Install and run:

```sh
qemu-system-x86_64 -enable-kvm -cpu host \
-smp 4 -m 6G \

\
-drive file=f45g.raw,format=raw,if=virtio,aio=io_uring,cache=none,discard=unmap \
\
-nic bridge,br=shared-102-br,model=virtio-net-pci \
\
-boot menu=on \
-cdrom ./Fedora-Workstation-Live-45-1.4.x86_64.iso \
-cdrom ./Fedora-KDE-Desktop-Live-45-1.4.x86_64.iso \
```

```sh
# with 3D acceleration
-device virtio-vga-gl -display sdl,gl=on,window-close=off \
-device virtio-vga-gl -display egl-headless -vnc :0 \

# without `-device virtio-vga-gl`, it's 2D only
-display vnc=:0
-display vnc=:0,password-secret=vncpw -object secret,id=vncpw,data=8charspw
```

```sh
qemu-system-x86_64 -enable-kvm -cpu host -smp 4 -m 6G \
-device virtio-vga-gl -display sdl,gl=on,window-close=off \
-nic bridge,br=shared-102-br,model=virtio-net-pci \
-drive file=proxmox.raw,format=raw,if=virtio,aio=io_uring,cache=none,discard=unmap \
-cdrom ./proxmox-ve_9.3-1.iso
```

#### Network options

Requires `nano /etc/qemu/bridge.conf` to have this content `allow shared-102-br`.

`echo 'allow shared-102-br' | sudo tee -a /etc/qemu/bridge.conf`

For Windows: `-nic bridge,br=shared-102-br`.

#### Block device options

`-drive` = `-blockdev`+ `-device`

#### Display options

- `-display sdl,gl=on`:
  - VMs responds to window resizing. `Ctrl+Alt+F` to fullscreen.
- `-display spice-app`: requires package `spice-gtk-tools` or `virt-viewer`.
  `,gl=on` seems not doing anything.
- `-display vnc=:0`:

On Linux:

- TigerVNC (tigervnc) is resizable and sharp.
- Remote Viewer (virt-viewer) is resizable but blurry.
- KRDC is sharp but not resizable, has no cursor problem.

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

## Use virt-manager

Install

```sh
sudo dnf install virt-manager
sudo usermod -aG libvirt $USER
reboot
```

- Video Virtio: check 3D acceleration
- Display Spice: Listen type: None, check OpenGL

## Use virsh

https://docs.fedoraproject.org/en-US/quick-docs/virtualization-getting-started/

```sh
sudo virt-install \
  --name myvm \
  --memory 2048 \
  --vcpus 2 \
  --disk size=2 \
  --os-variant win10 \
  --machine pc \
  --pxe \
  --print-xml > myvm.xml
#  --noautoconsole
#  --machine pc # is alias of i440fx
sudo virsh define myvm.xml
sudo virsh start myvm

sudo virsh shutdown myvm   # graceful
sudo virsh destroy myvm    # force off
```
