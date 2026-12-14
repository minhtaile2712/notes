---
title: qemu
---

# qemu

```sh
qemu-img create -f qcow2 Image.img 10G

qemu-kvm -enable-kvm -boot menu=on -drive file=Image.img -cpu host -smp 4 -m 8G \
-cdrom Fedora-Workstation-Live-x86_64-41-1.4.iso

qemu-kvm -enable-kvm -boot menu=on -drive file=Image.img -cpu host -smp 4 -vga virtio -display sdl,gl=on -m 8G \
-cdrom Fedora-Workstation-Live-x86_64-41-1.4.iso
```
