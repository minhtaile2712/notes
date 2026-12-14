---
title: distros
---

# Distros

## release dates

- 2025-02-11: Plasma 6.3
- 2025-03-19: Gnome 48
- 2025-04-15: Fedora 42: Gnome 48, Plasma 6.3
- 2025-06-17: Plasma 6.4
- 2025-09-17: Gnome 49
- 2025-10-21: Plasma 6.5
- 2025-10-28: Fedora 43: Gnome 49, Plasma 6.4
- 2026-02-17: Plasma 6.6
- 2026-03-18: Gnome 50
- 2026-04-28: Fedora 44: Gnome 50, Plasma 6.6
- 2026-06-16: Plasma 6.7
- 2026-09-16: Gnome 51
- 2026-10-14: Plasma 6.8
- 2026-11-03: Fedora 45: Gnome 51, Plasma 6.8 <======= NOW
- 2027-02-??: Plasma 6.9
- 2027-03-??: Gnome 52
- 2027-04-??: Fedora 46: Gnome 52, Plasma 6.9
- 2027-06-??: Plasma 6.10
- 2027-09-??: Gnome 53
- 2027-10-??: Plasma 6.11
- 2027-10-??: Fedora 47: Gnome 53, Plasma 6.10

## Ubuntu

- Ubuntu Server use `netplan`, `systemd-networkd`, `systemd-resolved`. Verify:
  `sudo cat /etc/netplan/*.yaml`, `systemctl status systemd-networkd`,
  `systemctl status systemd-resolved`
- On Ubuntu Server, `/etc/resolv.conf` is managed by `systemd-resolved`.
- PATH: `/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin`

https://releases.ubuntu.com/noble/ubuntu-24.04.3-desktop-amd64.iso
https://releases.ubuntu.com/noble/ubuntu-24.04.3-live-server-amd64.iso
https://cloud-images.ubuntu.com/releases/noble/release/ubuntu-24.04-server-cloudimg-amd64.img

Debian 12 Bookworm 2023-06-10, ends June 30, 2028
Ubuntu 20.04 LTS Focal 2020-04-23, ends May 31, 2025 - Based on Debian 10.0 (Buster)
Ubuntu 22.04 LTS Jammy 2022-04-21, ends June 2027 - Based on Debian 11.0 (Bullseye)
Ubuntu 24.04 LTS Noble 2024-04-25, ends 2029 - Based on Debian 12.0 (Bookworm)
