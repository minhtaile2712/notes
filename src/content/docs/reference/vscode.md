---
title: VS Code
---

## Installation

```sh
sudo tee /etc/yum.repos.d/vscode.repo << EOF >/dev/null
[code]
name=Visual Studio Code
baseurl=https://packages.microsoft.com/yumrepos/vscode
enabled=1
gpgcheck=1
gpgkey=https://packages.microsoft.com/keys/microsoft.asc
EOF
sudo dnf install code

sudo dnf install openssl3-libs shfmt
```

## Uninstallation

```sh
sudo dnf remove code
rm -rf ~/.config/Code ~/.vscode ~/.vscode-shared
```

## Tunnel

```sh
# Install
/usr/share/code/bin/code-tunnel tunnel service install --accept-server-license-terms --log info --cli-data-dir /home/user1/.config/Code --name tmt-f45

# Check
cat ~/.config/systemd/user/code-tunnel.service
systemctl --user status code-tunnel

# Monitor
code tunnel service log
journalctl --user -u code-tunnel -f

# Uninstall
code tunnel service uninstall
```

## Zoom

| Zoom level | Window | Browser |
| ---------- | ------ | ------- |
| 0          | 100%   | 100%    |
| +1         | 120%   | 125%    |
| +2         | 144%   | 150%    |
| +3         | 173%   | 175%    |
| +4         | 207%   | 200%    |
| +5         | 249%   | 250%    |
| +6         | 299%   | 300%    |
| +7         | 358%   | 400%    |
| +8         | 430%   | 400%    |

## Fix OPENGL crash

```sh
DIR=~/.local/share/applications
NAME=@(*chrome|*Code).desktop # {*chrome,*Code}.desktop
cp /usr/share/applications/$NAME $DIR
sed -i -E 's|^(Exec=[^ ]+)|\1 --ozone-platform=x11|' $DIR/$NAME
```
