---
title: ventoy
---

## Ventoy

- VTOYEFI contains 992 files.

```sh
# ventoy remount partition containing booted iso
# https://ventoy.net/en/doc_linux_remount.html
sudo udevadm trigger
ls /dev/mapper
sudo mkdir -p /mnt/sda1
sudo mount /dev/mapper/sda1 /mnt/sda1

# others
# diff -rq /run/media/user1/VTOYEFI/ /home/user1/Downloads/VTOYEFI/
sudo dd if=/dev/sda of=lba0.bin bs=512 count=1
hexdump -C lba0.bin
# sudo mount -o loop part1.img /mnt/part1 # if partition image
```

Mount virtual disk

```sh
sudo losetup -P -f /var/lib/libvirt/images/win10uefi.img
losetup -a # check
# sudo mount /dev/loop0p1 /mnt/part1
# sudo umount /mnt/part1
sudo losetup -d /dev/loop0
sudo losetup -D

# fat16 label need to be VTOYEFI
cd ~/opt/ventoy-1.1.16/
sudo bash Ventoy2Disk.sh -I /dev/loop0 -g -r 2048
sudo partprobe /dev/loop0 # run this after partition layout changed
```

```
https://github.com/ventoy/Ventoy/discussions/3184
added 1MB, show that minus 4KiB
added 1MB, show that minus 3MiB => add 3MiB for exfat

/boot/efi/EFI/Boot/bootx64.efi
/boot/efi/EFI/fedora/shimx64.efi
/boot/efi/EFI/Microsoft/Boot/bootmgfw.efi
```
