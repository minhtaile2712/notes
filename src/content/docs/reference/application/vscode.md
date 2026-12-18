---
title: VS Code
---

## Installation

```sh
echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" |
sudo tee /etc/yum.repos.d/vscode.repo > /dev/null
sudo dnf install code openssl3-libs
```

Remove completely:

```sh
sudo dnf remove code
rm -rf ~/.config/Code ~/.vscode-shared ~/.vscode
```

## Tunnel

```sh
# succeeded
/usr/share/code/bin/code-tunnel tunnel service install --accept-server-license-terms --log info --cli-data-dir /home/user1/.config/Code --name tmt-f45

# failed
/usr/share/code/bin/code-tunnel tunnel service install --accept-server-license-terms --log info --user-data-dir /home/user1/.config/Code --name tmt-f45
```

Monitor: `code tunnel service log` or `journalctl --user -u code-tunnel -f`.

```sh
ls ~/.config/systemd/user/
cat ~/.config/systemd/user/code-tunnel.service
systemctl --user status code-tunnel
systemctl --user cat code-tunnel
```

Remove: `code tunnel service uninstall`.
