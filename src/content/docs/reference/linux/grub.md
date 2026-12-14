---
title: grub
---

# GRUB

https://wiki.archlinux.org/title/GRUB
https://wiki.archlinux.org/title/GRUB/Tips_and_tricks

https://www.gnu.org/software/grub/manual/grub/html_node/Simple-configuration.html
https://www.gnu.org/software/grub/manual/grub/html_node/gfxmode.html
https://www.gnu.org/software/grub/manual/grub/html_node/gfxpayload.html

## GRUB CLI commands

At grub, press `c` to switch to CLI. Press `Esc` to go back.

```sh
halt # poweroff
reboot # restart
fwsetup # boot into firmware setup (UEFI/BIOS)
videoinfo # list supported resolutions (Debian only)
```

## Debian

- The GRUB boot menu comes from `/boot/grub/grub.cfg`, which is generated
  by `grub2-mkconfig` from `/etc/grub.d/*` and `/etc/default/grub`.

```sh
# rename a menu entry
sudo nano /etc/default/grub
### upsert these
# rename default menu entry
GRUB_DISTRIBUTOR=new-name

# change grub resolution
GRUB_GFXMODE=1280x1024 # run `videoinfo` in CLI to see supported res.
###
sudo update-grub
```
