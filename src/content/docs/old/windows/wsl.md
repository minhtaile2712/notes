---
title: wsl
---

# wsl

- To see WSL files, enter `\\wsl$` at Explorer address bar.
- All distros:
  - Use one network interface.
  - Have the same IP address.
  - Share the ports space.

## Commands

```sh
# Install offline
https://learn.microsoft.com/en-us/windows/wsl/install#offline-install

wsl --list --running
wsl --shutdown
wsl --terminate <distroName>

# Locate the .vhdx file
(Get-ChildItem -Path HKCU:\Software\Microsoft\Windows\CurrentVersion\Lxss | Where-Object { $_.GetValue("DistributionName") -eq 'Ubuntu' }).GetValue("BasePath") + "\ext4.vhdx"

wsl --install -d Debian --location D:\WSLs\Debian
```

## Tasks

### Use only VSCode

```sh
sudo nano /etc/wsl.conf
### paste this
[interop]
appendWindowsPath=false
###

nano ~/.bashrc
### paste this
export PATH="/mnt/c/Users/User1/AppData/Local/Programs/Microsoft VS Code/bin:$PATH"
###
```

### Change host name

```sh
sudo nano /etc/wsl.conf

# Add this
[network]
hostname = tmt-wsl-u24
generateHosts = false

sudo nano /etc/hosts
# Replace existing hostname with the new.

wsl --shutdown
```

### Move WSL

```sh
# Create folder D:\WSLs\Debian first
wsl --export Debian D:\WSLs\Debian\ext4.vhdx --format vhd
wsl --unregister Debian
wsl --import-in-place Debian D:\WSLs\Debian\ext4.vhdx

# Create folder D:\WSLs\Ubuntu first
wsl --export Ubuntu D:\WSLs\Ubuntu\ext4.vhdx --format vhd
wsl --unregister Ubuntu
wsl --import-in-place Ubuntu D:\WSLs\Ubuntu\ext4.vhdx
```

### Mount VHD in WSL

```sh
$VHDPath = 'C:\Users\minht\VMs\Debian12\Virtual Hard Disks\Debian12.vhdx'

$physicalDrive = "\\.\PhysicalDrive$((Mount-VHD -Path $VHDPath -PassThru | Get-Disk).Number)"
wsl --mount $physicalDrive --partition 2
# do todos
wsl --unmount $physicalDrive
Dismount-VHD $VHDPath

wsl --mount --vhd $VHDPath --partition 2
# do todos
wsl --unmount $VHDPath
```

### Import

Install

```sh
docker run --name debian12 debian:bookworm
docker export debian12 > debian12.tar
wsl.exe --import Debian12 "D:\WSLs\Debian12" ./debian12.tar # start again
```

Launch:
`wsl -d Debian12`

Configure

```sh
# Switch to systemd init system
echo -e "[boot]\nsystemd=true" | tee /etc/wsl.conf >/dev/null
apt update && apt install systemd-sysv # systemd dbus

# Install packages...
# Add user user1...
```

Switch default user:
`wsl --manage Debian12 --set-default-user user1`

Debug

```sh
wsl --shutdown
systemctl --user status
sudo journalctl -xeu user@$(id -u)
```
