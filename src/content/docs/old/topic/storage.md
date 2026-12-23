---
title: storage
---

# Storage

- dolphin: of 29.4 GiB, free 11.2 GiB
- df: total 29.36 GiB, available 11.19 GiB, used 16.65
- kpart: size 30 GiB, available 13.35 GiB, used 16.65 GiB

## Disk

Keywords: linux size, disk size, partition size, folder size, file size

- `Disk Usage Analyzer` (package `baobab`) show incorrect size of many folders due to lack of permission.
  Solution: `sudo baobab`.
- Disk benchmark tool: `kdiskmark`.
- Tools: fdisk, parted, cfdisk, gparted, mkfs.\*

```sh
# Test write speed
dd if=/dev/zero of=~/testfile bs=2G count=1 oflag=dsync
dd if=/dev/zero of=~/testfile bs=4k count=32768 oflag=dsync
```

### Disk info

```sh
# show disk physical info, partition physical info
sudo fdisk -l # /dev/sda

# show partition layout/filesystem/size/usage/mountpoint
# this take account of file-system overhead
df -Th # -h (B, KiB, MiB, GiB), -B1 (B), -BK (KiB) - default, -BM (MiB)

sudo blockdev --getsize64 /dev/sda # show disk size in Bytes
cat /sys/block/sda/size # show disk size in sectors (1s = 512B)
```

### Disk usage

```sh
# RECOMMENDED
du -hs * .* # List size of all folders, all files, sorted
du -hs *    # List size of folders, files, sorted
du -hs .*   # List size of hidden folders, hidden files, sorted
du -hs      # List size of current folder

du -hd1 # List size of all folders, unsorted
du -had1    # List size of all folders, all files, unsorted

# FOR FILES
ls -lhs # List actual size of files, folders is always 4.0K
ls -lh # List apparent size of files, folders is always 4.0K
ls -plash | grep -v / # List actual size of files

find . -maxdepth 1 -type f | wc -l # Count number of files

# 2>/dev/null # hide error
```

## Partition

- If install Linux first (or create EFI system partition there),
  then don't need to install Windows twice.
- 1 + 1007 (EFI System Partition) + 102416 (Windows) + 104448 (Fedora) + the rest

Keywords: partition table

https://uefi.org/specs/UEFI/2.11/05_GUID_Partition_Table_Format.html#gpt-disk-layout-with-protective-mbr
https://docs.werwolv.net/pattern-language

```
 0 0    pm Protective MBR
 1 1    ph Primary GPT Header
 2 2    pa Primary GPT Partition Entry Array
.. ..   pa
33 33   pa
34 34   |fl First usable LBA
.. ..   |
66 n-34 | ll Last usable LBA
67 n-33 ba Backup GPT Partition Entry Array
.. ..   ba
98 n-2  ba Backup GPT Partition Entry Array
99 n-1  bh Backup GPT Header/Alternative LBA
```

### Rename partition

```sh
# detect gnome/kde plasma
# /usr/share/wayland-sessions has plasma.desktop or gnome.desktop
# /usr/share/plasma or /usr/share/gnome

# ntfslabel, fatlabel, exfatlabel, swaplabel
# max 16 chars for ext4 label
# avoid spaces if possible, use _ or - instead
sudo e2label /dev/nvme0n1p7 MyLabel # set
sudo e2label /dev/nvme0n1p7 # check

sudo udevadm trigger /dev/nvme0n1p7 # refresh part
sudo udevadm trigger /dev/nvme0n1 # refresh all parts on drive
sudo udevadm trigger # refresh all drives on system
```

### Mount partition

```sh
sudo chown -R user1:user1 /mnt/data # WARNING: recursive!
sudo chown user1:user1 /media/user1/DataExt4
```

```sh
sudo mkdir -p /mnt/data
echo "UUID=the-part-uuid /mnt/data ext4 defaults 0 2" | sudo tee -a /etc/fstab

sudo systemctl daemon-reload
sudo mount -a

# trouble shoot
sudo partprobe /dev/nvme0n1
findmnt /dev/nvme0n1p10
sudo umount -f /dev/nvme0n1p10
```

### Windows

- Drive's Capacity reports the actual size of partitions minus 4 KiB.
- `This PC` needs n\*1024+1 MB to see as n GB.
- When creating partitions, `Disk Management` leaves 1 MB after, `Windows Installer`/`diskpart` doesn't.
- Newly-installed Windows 10 creates Recovery partition and leaves 1MB after.
  => Use `n*1024+1 +117 +1` if planning to re-create the part right after Recovery part
  without deleting the Recovery part beforehand, when creating partition for Windows.

- For Windows 11 Business installer:
  - Cleaned disk: show 102398, create 65537 part => 1+200+16+65537+...36645...+1
- For Windows 11 Business, "previous version of installer":
  - Cleaned disk: show 102400, create `65537+217` part => 1+200+16+65537+...36645...+1
  - GPT w/o part: show 102399, create 65537+216 part, => 1+200+16+65537+...36645...+1
- For Windows 10 Business installer:
  - Cleaned disk: show 102400, create `65537+117` part => 1+100+16+65537+...36745...+1
  - GPT w/o part, show 102399, create 65537+116 part, => 1+100+16+65537+...36745...+1

### Self re-install on Windows

100G (Data, images) + 32M (VTOYEFI) + 16M+50G (Win) + 100M (EFI)

59G + 32M + 359G + 16M + 39G + 19G + 910M

### Fix order on Linux

```sh
sudo fdisk /dev/nvme0n1

x # expert mode
f # fix order, re order, re-order
r # return
p # verify
w # write and exit
```

### Create EFI partition on Linux

```sh
sudo fdisk /dev/sdX
### run these
g Enter # create new GPT partition table
n Enter # create new partition
Enter # partition number, accept default 1
Enter # first sector, accept default 2048
+1007M Enter # set size to 1007 MiB
y Enter # remove the signature
t Enter # change partition type
??? Enter # choose partition number
1 Enter # choose EFI System type
p Enter # verify
w Enter # write and exit
###
sudo mkfs.fat -F 32 /dev/sdX1
# sudo mkfs.ntfs -Q /dev/sdX1 # -L "MyData"
```

## File systems

### Btrfs

- Btrfs can be shrinked online (live) using KDE Partition Manager easily.

- Btrfs
  - Performance: raw + preallocated + disable CoW.
  - Snapshot, thin: raw + sparses + keep CoW.

### ext4

- ext4
  - Performance: raw + preallocated.
  - Snapshot + thin: qcow2 + spare.

- ext4 can be shrinked offline (unmounted) using KDE Partition Manager.
  - Calculate min MiB num from used block num from `sudo e2fsck -f /dev/sdXN` offline.
  - If NOT USING KPart, may resize the fs with `sudo resize2fs -M /dev/sdXN`.

```sh
sudo tune2fs -l /dev/sda6 | grep -iE 'block size|block count'
sudo tune2fs -m 1 /dev/sda6 # Set reserved space to 1% (~190 MB)
```

### LVM

```
Physical Disk (sda)
       ↓
PV  Physical Volume     ← LVM "claims" the disk
       ↓
VG  Volume Group        ← a pool combining one or more PVs
       ↓
LV  Logical Volume      ← slices of the VG, each appears as a block device
```

- Step 1: expand LV, step 2: expand ext4

```sh

# Expand the LV by 10.00 GiB
sudo lvextend -L +10G /dev/ubuntu-vg/ubuntu-lv

# Expand all remaining VG space
sudo lvextend -l +100%FREE /dev/ubuntu-vg/ubuntu-lv

# Expand the ext4 filesystem inside
sudo resize2fs /dev/ubuntu-vg/ubuntu-lv
```

```sh
# See PE Size, usually 4.00 MiB
sudo vgdisplay ubuntu-vg | grep "PE Size"
# See block size, usually 4.00 KiB
sudo tune2fs -l /dev/ubuntu-vg/ubuntu-lv | grep 'Block size'

# 256 blocks = 1 MiB
# 1 LVM extent = 1024 blocks = 4 MiB
```

```sh
# Physical Volume summary
# a PV can be /dev/sda3
pvs
pvdisplay # -s

# Volume Group summary
# a VG can be ubuntu-vg, pve
vgs
vgdisplay # -s

# Logical Volume summary
# a LV can be ubuntu-lv, data, root, swap, vm-100-disk-0
lvs
lvdisplay
```

### ZFS

```sh
sync && echo 3 > /proc/sys/vm/drop_caches # flush zfs arc
```

### NTFS

NTFS is read-only when dirty. Check: `journalctl -b | grep -i ntfs`

See NTFS status

```sh
grep -iE NTFS /boot/config-$(uname -r)
```

Enable ntfs3

```sh
# confirm the module is available
modinfo ntfs3

# tell udisks2 to prefer ntfs3 over the ntfs-3g FUSE helper
sudo mkdir -p /etc/udisks2
echo -e "[defaults]\nntfs_drivers=ntfs3,ntfs" | sudo tee /etc/udisks2/mount_options.conf

sudo systemctl restart udisks2
```

## Misc

```sh
lsblk
lsblk -f
lsblk -o NAME,SIZE,MODEL,SERIAL

lsblk -o NAME,PARTTYPE,PARTTYPENAME,PARTFLAGS
sudo parted /dev/sda print all
sudo parted /dev/sda print

lsblk -o NAME,FSTYPE,SIZE,FSUSED,FSAVAIL,MOUNTPOINTS,LABEL

59G + 32M + 359G + 16M + 39G + 19G + 910M

# See exact disk id
ls -l /dev/disk/by-id/ | grep -i ssd
# /dev/disk/by-id/ata-CT240BX500SSD1_2021E3FCD3FD
ls -l /dev/disk/by-id/ | grep -i nvme
# /dev/disk/by-id/nvme-SAMSUNG_MZVLB256HBHQ-00000_S4GGNA0NA08745
```
