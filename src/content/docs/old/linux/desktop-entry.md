---
title: desktop-entry
---

# Desktop Entry

https://specifications.freedesktop.org/desktop-entry/latest/
https://specifications.freedesktop.org/icon-theme/latest/
https://specifications.freedesktop.org/basedir/latest/

- `/usr/share/applications/`: `$XDG_DATA_DIRS/applications/`: system.
- `~/.local/share/applications/`: `$XDG_DATA_HOME/applications/`: user.

## Usage

https://learning.postman.com/docs/getting-started/installation/installation-and-updates/#create-a-linux-launcher-icon

Create ARDM desktop entry

```sh
wget dl.ff.io.vn/ardm.AppImage
chmod +x ./ardm.AppImage && ./ardm.AppImage --appimage-extract
mkdir -p ~/opt/ && mv ./squashfs-root/ ~/opt/ardm/

mkdir -p ~/.local/share/applications/
cat > ~/.local/share/applications/ardm.desktop << EOF
[Desktop Entry]
Type=Application
Name=Another Redis Desktop Manager
Exec=$HOME/opt/ardm/another-redis-desktop-manager
Icon=$HOME/opt/ardm/another-redis-desktop-manager.png
Categories=Development;
Keywords=ardm;rdm;
EOF
```

Create scrcpy desktop entry:

```sh
ln -s ~/opt/scrcpy/scrcpy ~/.local/bin/scrcpy

mkdir -p ~/.local/share/applications/
cat > ~/.local/share/applications/scrcpy.desktop << EOF
[Desktop Entry]
Name=scrcpy
Exec=$HOME/opt/scrcpy/scrcpy
Icon=$HOME/opt/scrcpy/icon.png
Terminal=false
Type=Application
Categories=Development;
EOF
```

## Other

```sh
# Find icons
find /usr/share/icons  -name 'btop.*'
find ~/.local/share/icons  -name 'btop.*'
```

```sh
# https://specifications.freedesktop.org/icon-theme/latest/
# ~/.local/share/icons/ # user-specific icons
# ~/.icons/ # legacy user location
# /usr/share/icons/ # system-wide themed icons (e.g. /usr/share/icons/hicolor/*/apps/mega.*)
# /usr/share/pixmaps/ # fallback, older/simpler apps often install here
# cp ~/opt/Postman/app/resources/app/assets/icon.png ~/.local/share/icons/hicolor/128x128/apps/postman.png # Failed
```
