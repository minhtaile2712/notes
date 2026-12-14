---
title: multipass
---

# Multipass

## Multipass on Windows

```sh
# Multipass downloads this:
https://cloud-images.ubuntu.com/releases/noble/release/ubuntu-24.04-server-cloudimg-amd64.img

# Multipass save them at:
C:\ProgramData\Multipass\cache\vault\images

# Multipass converts them using this:
qemu-img convert -O vhdx ./ubuntu.img ./ubuntu.vhdx

# Multipass remove ./ubuntu.img, and copy ./ubuntu.vhdx to instance dir
# Multipass saves instances at:
C:\ProgramData\Multipass\data\vault\instances

# Multipass resize the instance image:
# fsutil sparse queryflag .\ubuntu.vhdx
fsutil sparse setFlag ./ubuntu.vhdx 0
# Get-VHD ./ubuntu.vhdx
Resize-VHD ./ubuntu.vhdx -SizeBytes 20GB

# Multipass create cloud-init-config.iso at instance dir

# Multipass create VM with them and launch
```
