---
title: Virtualization
---

Most simple: qemu-system-x86_64 \
With GUI: virt-manager

## Use qemu-system-x86_64

Install:

```sh
sudo dnf install -y qemu-system-x86
```

Create a new virtual disk image:

```sh
truncate -s 40G f45g.raw
```

Prepare network

```sh
BR=shared-102-br
nmcli c a type bridge ifname $BR con-name $BR \
bridge.stp no bridge.forward-delay 0 \
ipv4.method shared ipv4.addresses 192.168.102.1/24

sudo firewall-cmd --zone=trusted --add-interface=$BR --permanent
sudo firewall-cmd --reload

echo "allow $BR" | sudo tee -a /etc/qemu/bridge.conf
```

Install Linux VM:

```sh
qemu-system-x86_64 -enable-kvm -cpu host -smp 4 -m 6G \
-device virtio-vga-gl -display sdl,gl=on,window-close=off \
-nic bridge,br=shared-102-br,model=virtio-net-pci \
-drive file=f45g.raw,format=raw,if=virtio,aio=io_uring,cache=none,discard=unmap \
-cdrom ./Fedora-Workstation-Live-45-1.4.x86_64.iso
```

Run Linux VM:

```sh
qemu-system-x86_64 -enable-kvm -cpu host -smp 4 -m 6G \
-device virtio-vga-gl -display sdl,gl=on,window-close=off \
-nic bridge,br=shared-102-br,model=virtio-net-pci \
-drive file=f45g.raw,format=raw,if=virtio,aio=io_uring,cache=none,discard=unmap
```

## Use Cockpit

Install

```sh
sudo systemctl enable --now cockpit.socket
sudo dnf install cockpit-machines
```

## Use Virtual Machine Manager

Install:

```sh
sudo dnf install virt-manager
sudo usermod -aG libvirt $USER
reboot
```

Enable 3D acceleration for VM:

- In settings, at Video Virtio, check 3D acceleration.
