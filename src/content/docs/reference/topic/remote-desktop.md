---
title: remote-desktop
---

# remote desktop

- xfreerdp: `RightShift+Enter`: toggle fullscreen
- sdl-freerdp: `Ctrl+Alt +Enter`: toggle fullscreen
- wlfreerdp: LAGGY AND CHOPPY, DO NOT USE
- Windows 10 LTSC to f44k: enter user name and check "allow to save credential"
- `sudo dnf install openh264` to solve black screen

```sh
+f # fullscreen mode
+dynamic-resolution # Enable window resizing and update resolution accordingly
/smart-sizing # Enable window resizing and stretch the image accordingly
+auto-reconnect
/scale-desktop:100to500 # only work with Windows remote

/scale:100or140or180 # never worked
/scale-device:100or140or180 # never worked
```

## Debug on Fedora KDE

```sh
journalctl --user -u app-org.kde.krdpserver.service -f
```

We may add a user under Usernames to solve black screen and immediate logoff.

## KDE on Fedora 44

- Package `freerdp` is pre-installed.
- any% is the same.

```sh
# Bad for multi-monitor setup with different DPI
xfreerdp /v:192.168.10.157 /u:user1 /p:ffff +dynamic-resolution # to Windows, excellent
# Good for multi-monitor setup with different DPI
sdl-freerdp /v:192.168.10.157 /u:user1 /p:ffff +dynamic-resolution # to Windows, excellent

xfreerdp /v:192.168.10.247:3390 /u:user1 /p:ffff # to f44g, excellent
xfreerdp /v:192.168.10.181:3390 /u:user1 /p:ffff # to f44k, excellent
sdl-freerdp /v:192.168.10.247:3390 /u:user1 /p:ffff /w:1920 /h:1440 # to f44g, good
sdl-freerdp /v:192.168.10.181:3390 /u:user1 /p:ffff /w:1920 /h:1440 # to f44k, cursor problem
```

## Gnome on Fedora 44

```sh
# 150%, to Windows/f44g/f44k, desktop sharing
xfreerdp /v:host-or-ip /u:user1 /p:ffff # appear smaller
# 200%, to Windows/f44g/f44k, desktop sharing
xfreerdp /v:host-or-ip /u:user1 /p:ffff # excellent

# any%
sdl-freerdp /v:192.168.10.157 /u:user1 /p:ffff +dynamic-resolution # to Windows, excellent
sdl-freerdp /v:192.168.10.247:3390 /u:user1 /p:ffff /w:1920 /h:1440 # to f44g, good
sdl-freerdp /v:192.168.10.181:3390 /u:user1 /p:ffff /w:1920 /h:1440 # to f44k, cursor problem
```

## Remmina

- Remmina does not capture Alt+Tab.
- Remmina has scaling problem.
- This can solve scaling problem, but the pointer is big.
  https://gitlab.com/Remmina/Remmina/-/issues/1778

## related projects

[rustdesk](https://github.com/rustdesk/rustdesk) (70.9k, both)
[FreeRDP](https://github.com/FreeRDP/FreeRDP) (10.7k, both)
[xrdp](https://github.com/neutrinolabs/xrdp) (5.6k, server)
[Guacamole](https://guacamole.apache.org/)

## Debug

```sh
systemctl --user status app-org.kde.krdpserver.service
systemctl --user restart app-org.kde.krdpserver.service
journalctl --user -u app-org.kde.krdpserver.service -f
```
