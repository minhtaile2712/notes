---
title: Fedora
---

This guide tells about what to do after installing new Fedora KDE.

## To-dos

### Enable remote access

```sh
sudo systemctl enable --now sshd
# systemctl status sshd # check
```

### Config parallel updates

Configure parallel downloads for faster updates.

```sh
sudo dnf config-manager setopt max_parallel_downloads=10
# cat /etc/dnf/dnf.conf # check
```

### Config Flatpak

Replace the Fedora repository with Flathub:

```sh
URL=https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak remote-add --user --if-not-exists flathub $URL
flatpak remote-delete fedora
# flatpak remotes # check
```

This also helps prevent the Discover app from hanging on the Updates page.

### Config software center

- Open `Discover` app and click `Settings` in the sidebar.
- On the `Settings` page, click the `Make Default` button next to the `Flatpak` section.
- In the top-right corner, click the three-dot button, then click `Configure Updates...`.
- In the `Software Update - System Settings` window that opens, next to
  `Apply system updates`, select `Immediately`, then click `Apply`.

### Replace office suite

Replace the pre-installed office suite with a better one:

```sh
flatpak install flathub org.onlyoffice.desktopeditors
sudo dnf remove 'libreoffice*' -y
```

### Tweak taskbar behavior

Change taskbar settings to work like Windows:

- Right-click the taskbar, select `Configure Icons-Only Task Manager...`.
- In the `Icons-Only Task Manager Settings` window that opens, click `Behavior`in the sidebar.
- Next to `Clicking grouped task`, select `Shows small window previews`, then click `OK`.

### Tweak drag drop behavior

Change drag and drop behavior in File Manager:

- Open `System Settings`, select `General Behavior` (under `Workspace`).
- Scroll down to `Drag and Drop` section, at `When dragging files or folders`, choose `Move if on the same device`.

### Tweak Alt+Tab behavior

Disable window highlighting when using Alt+Tab:

- Open `System Settings`, select `Window Management` (under `Apps & Windows`).
- Select `Task Switcher`, uncheck `Show selected window`.

### Tweak animations

Disable fading animation:

- Open `System Settings`, select `Animations` ( under `Appearance & Style`).
- At `Fading popups`, uncheck `Fade popups in and out`.

### Add swap

Set up disk swap:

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

Enable Hibernate after [adding swap](#add-swap):

```sh
# find the UUID of the swap partition
lsblk -f | grep swap

# enable hibernate
UUID=7d8c29d9-1eac-4079-845c-63597adb4c62
sudo grubby --update-kernel=ALL --args="resume=UUID=$UUID"
sudo dracut -f --regenerate-all
```
