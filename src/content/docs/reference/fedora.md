---
title: Fedora
---

## To-dos

- For dual-boot Fedora Gnome and KDE, first installation must be ext4.
- See battery percentage: `cat /sys/class/power_supply/BAT0/capacity`.

```sh
flatpak remote-delete fedora # prevent Discover from hanging
URL=https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak remote-add --if-not-exists --user flathub $URL
# flatpak remotes # check

# Configure parallel download
sudo dnf config-manager setopt max_parallel_downloads=10
# cat /etc/dnf/dnf.conf # check

# Remove LibreOffice suite
sudo dnf remove 'libreoffice*' -y

sudo systemctl enable --now sshd
# systemctl status sshd # check

# Expand live session storage
sudo mount -o remount,size=8G /run
# df -h /run # check
```

### Change taskbar behavior

- Right-click any icon in the task bar, select `Configure Icons-Only Task Manager...`.
- On the left nav bar, select `Behavior`.
- At `Clicking grouped task`, select `Shows small window previews`, select `OK`.

## How-tos

### Add swap

- Open the pre-installed application `KDE Partition Manager`.
- On the left pane `Devices`, select the correct boot disk.
- On the right pane with partition list, identify the correct partition.
  It's by default the last partition whose `Type` is `btrfs` and `Label` is `fedora`.
- Right-click on it, choose `Resize/Move`, edit `Size` so that
  `Free space after` is at least as big as RAM size. Select `OK`.
- Right-click `unallocated` space, select `New`,
  at `File system` choose `linuxswap`. Select `OK`.
- Select `Apply` button to apply changes.
- Reboot for the system to use the new swap partition.

### Enable Hibernate

After [adding swap](#add-swap):

```sh
# find the UUID of the swap partition
lsblk -f | grep swap

# enable hibernate
UUID=7d8c29d9-1eac-4079-845c-63597adb4c62
sudo grubby --update-kernel=ALL --args="resume=UUID=$UUID"
sudo dracut -f --regenerate-all
```

### Disable swap on zram

Temporary:

```sh
sudo swapoff /dev/zram0
```

Persistently

```sh
sudo touch /etc/systemd/zram-generator.conf
# sudo dnf remove zram-generator-defaults # or
reboot
```

To check, run `zramctl` or `swapon`.

### Change drag and drop behavior in explorer

Open `System Settings`, select `General Behavior` (under `Workspace`), scroll down to `Drag and Drop` section, at `When dragging files or folders`, choose `Move if on the same device`.

### Disable window highlighting during alt tab

Open `System Settings`, select `Window Management` (under `Apps & Windows`), select `Task Switcher`, uncheck `Show selected window`.

### Disable fading animation

Open `System Settings`, select `Animations` ( under `Appearance & Style`), at `Fading popups`, uncheck `Fade popups in and out`.

### Restart the taskbar

```sh
kquitapp6 plasmashell; kstart plasmashell 2>/dev/null
```

### Add taskbar on other monitor

- Right-click the taskbar, select `Show Panel Configuration`.
- Select `Add Panel`, select `Default Pannel`.
- Or select `Clone Panel`, choose a position (an arrow) on desired monitor.

## Tips

### Convert hexadecimal to decimal

- With KRunner, press `Alt+Space` or `Alt+F2`, type `0x200`.
- In terminal, run `echo $((0x200))` or `printf "%d\n" 0x200`.

## Cockpit

```sh
sudo systemctl enable --now cockpit.socket

# for managing VMs
sudo dnf install cockpit-machines
```

## Download Links

- https://fedoraproject.org/torrents/
- https://mirrormanager.fedoraproject.org/

- https://download.fedoraproject.org/pub/fedora/linux/releases/45/KDE/x86_64/iso/
  - https://mirror.freedif.org/fedora/fedora/linux/releases/45/KDE/x86_64/iso/Fedora-KDE-Desktop-Live-45-1.4.x86_64.iso 48-52 MBps
  - https://mirror.twds.com.tw/fedora/fedora/linux/releases/45/KDE/x86_64/iso/Fedora-KDE-Desktop-Live-45-1.4.x86_64.iso 40-50 MBps
  - https://mirror.nyist.edu.cn/fedora/releases/45/KDE/x86_64/iso/Fedora-KDE-Desktop-Live-45-1.4.x86_64.iso 27-31 MBps
  - https://mirrors.jlu.edu.cn/fedora/releases/45/KDE/x86_64/iso/Fedora-KDE-Desktop-Live-45-1.4.x86_64.iso 28-30 MBps
  - https://mirrors.bfsu.edu.cn/fedora/releases/45/KDE/x86_64/iso/Fedora-KDE-Desktop-Live-45-1.4.x86_64.iso 16-20 MBps
- https://dl.fedoraproject.org/pub/fedora/linux/releases/45/KDE/x86_64/iso/Fedora-KDE-Desktop-Live-45-1.4.x86_64.iso 36-40 MBps

Fedora Rawhide:

- https://download.fedoraproject.org/pub/fedora/linux/development/rawhide/KDE/x86_64/iso/
  - https://mirror.freedif.org/fedora/fedora/linux/development/rawhide/KDE/x86_64/iso/Fedora-KDE-Desktop-Live-Rawhide-20261021.n.0.x86_64.iso
- https://dl.fedoraproject.org/pub/fedora/linux/development/rawhide/KDE/x86_64/iso/Fedora-KDE-Desktop-Live-Rawhide-20261021.n.0.x86_64.iso

## Grub

- The GRUB boot menu comes from `/boot/grub2/grub.cfg`.
- `grub2-mkconfig` uses `/etc/default/grub` and `/etc/grub.d/*` to create it.

```sh
sudo nano /etc/default/grub
### upsert these
# rename default menu entry
GRUB_DISTRIBUTOR=new-name

# change grub resolution
GRUB_TERMINAL_OUTPUT=gfxterm
GRUB_GFXMODE=1366x854,auto

# save default boot
GRUB_DEFAULT=saved
GRUB_SAVEDEFAULT=true
###
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

One time boot

```sh
# Find available entries (use them without .conf)
sudo ls /boot/loader/entries/

# One-time (reverts after that boot)
sudo grub2-reboot 2 # by number (0-based order): boots the 3rd entry
sudo grub2-reboot "example-gnu-linux" # by name
sudo grub2-reboot "uefi-firmware" # by id
# sudo systemctl reboot --firmware-setup

# Persistent (stays until changed)
sudo grub2-set-default 2
sudo grub2-set-default "example-gnu-linux"

# Verify what's queued
sudo grub2-editenv list
# shows: saved_entry=example-gnu-linux
# or:    next_entry=example-gnu-linux
```

## Virtuallization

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

```sh
# https://manpages.debian.org/testing/qemu-system-x86/qemu-system-x86_64.1.en.html
man qemu-system-x86_64

# qemu-img create -f qcow2 Image.qcow2 10G
# -drive file=Image.qcow2

# VMs responds to window resizing
qemu-system-x86_64 -enable-kvm \
-cpu host \
-device virtio-vga-gl \
-display sdl,gl=on \
-smp 2 -m 6G \
-cdrom ./Fedora-KDE-Desktop-Live-45-1.4.x86_64.iso \
\
-nic bridge,br=shared-102-br # nano /etc/qemu/bridge.conf # allow shared-102-br

# Ctrl+Alt+F to fullscreen
-display sdl,gl=on

# ,gl=on seems not doing anything.
# requires package spice-gtk-tools or virt-viewer
-display spice-app

# TigerVNC Viewer is resizable and sharp.
# Remote Viewer (virt-viewer) is resizable too, but blurry.
# KRDC is sharp but no resizable, no cursor.
-display vnc=:0

-boot menu=on
```

For virt-manager GUI:

- Video Virtio: check 3D acceleration
- Display Spice: Listen type: None, check OpenGL

## Flatpak

- Google Chrome Flatpak has some limitations:
  - Need Flatseal for "app" permissions.
  - Cannot detect location in Google Maps site.

```sh
flatpak install flathub io.missioncenter.MissionCenter
flatpak list --app # list installed apps
flatpak run the.app.id
flatpak uninstall the.app.id --delete-data # --delete-data ~= rm -r ~/.var/app/the.app.id
```

## Checksum

- `fedora.pgp` and Ubuntu's `SHA256SUMS.gpg` is text (ASCII-armored).
- `fedora.gpg` is binary (raw).
- `gpgv` expects binary. Dearmor with `gpg --dearmor < fedora.pgp > fedora-binary.gpg`.
- Get SHA256 checksum of a file: `sha256sum ./file-name.iso`.
- Get SHA256 checksum for all: `sha256sum --ignore-missing -c checksums.txt`.

```sh
wget https://dl.fedoraproject.org/pub/fedora/linux/releases/45/KDE/x86_64/iso/Fedora-KDE-45-1.4-x86_64-CHECKSUM

# optional
wget https://fedoraproject.org/fedora.gpg # binary
gpgv --keyring ./fedora.gpg Fedora-KDE-45-1.4-x86_64-CHECKSUM

sha256sum --ignore-missing -c Fedora-KDE-45-1.4-x86_64-CHECKSUM
```

## Recreate boot entry

```sh
sudo mount /dev/sdXY /mnt -o subvol=root # mount the btrfs root subvolume
sudo mount /dev/sdXW /mnt/boot # mount the separate /boot partition

sudo mount --bind /dev /mnt/dev
sudo mount --bind /proc /mnt/proc
sudo mount --bind /sys /mnt/sys
sudo mount --bind /run /mnt/run
sudo mount --bind /dev/pts /mnt/dev/pts

sudo mount --bind /sys/firmware/efi/efivars /mnt/sys/firmware/efi/efivars
sudo mount /dev/sdXZ /mnt/boot/efi # mount the new EFI partition

sudo chroot /mnt

# run this inside to check mounts
findmnt

# run this if UEFI firmware was reset
efibootmgr --create --disk /dev/nvme0n1 --part 1 --loader "\EFI\fedora\shimx64.efi" --label "Fedora"
# efibootmgr -v # verify

# run this if re-created EFI partition
grub2-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id=fedora --force
grub2-mkconfig -o /boot/grub2/grub.cfg
blkid /dev/sdXN # Find the new UUID of the EFI partition
nano /etc/fstab # Locate the /boot/efi line and replace the old UUID with the new one
```

## Boot to text mode (without de)

Boot from your Fedora Live CD.

- At the GRUB boot menu, highlight the option to start Fedora and press e to edit the boot parameters.
- Locate the line that begins with linux (or linuxefi).
- Add a space and the number 3 to the very end of that line.
- Press Ctrl + X to boot.

Username: liveuser
Password: (Leave blank and press Enter)

## Calculator

- `bc -l`: the `-l` enables decimal support, type `quit` to exit.
- `python`: type `exit` to exit.
- `echo $(( 5 + 5 ))`.
