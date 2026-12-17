---
title: Virtualization
---

Most simple: qemu-system-x86_64 \
With GUI: virt-manager

## Use qemu-system-x86_64

Create a new virtual disk image:

```sh
truncate -s 40G f45g.raw # on btrfs
# qemu-img create -f qcow2 f45g.qcow2 40G # on ext4
```

Install and run:

```sh
qemu-system-x86_64 -enable-kvm -cpu host \
-boot menu=on \
-device virtio-vga-gl \
-display sdl,gl=on,window-close=off \
\
-smp 4 -m 6G \
-drive file=f45g.raw,format=raw,if=virtio,aio=io_uring,cache=none,discard=unmap \
\
-nic bridge,br=shared-102-br,model=virtio-net-pci \
\
-cdrom ./Fedora-Workstation-Live-45-1.4.x86_64.iso \
-cdrom ./Fedora-KDE-Desktop-Live-45-1.4.x86_64.iso \
```

#### Network options

Requires `nano /etc/qemu/bridge.conf` to have this content `allow shared-102-br`.

For Windows: `-nic bridge,br=shared-102-br`.

#### Block device options

`-drive` = `-blockdev`+ `-device`

#### Display options

- `-display sdl,gl=on`:
  - VMs responds to window resizing.
  - `Ctrl+Alt+F` to fullscreen.
- `-display spice-app`: requires package `spice-gtk-tools` or `virt-viewer`.
  `,gl=on` seems not doing anything.
- `-display vnc=:0`:
  - TigerVNC Viewer is resizable and sharp.
  - Remote Viewer (virt-viewer) is resizable but blurry.
  - KRDC is sharp but not resizable, has no cursor problem.

## Use virt-manager

For virt-manager GUI:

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
