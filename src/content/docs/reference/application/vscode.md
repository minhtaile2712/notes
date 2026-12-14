---
title: vscode
---

# vscode

## Install on Fedora 45

```sh
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc &&
echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\nautorefresh=1\ntype=rpm-md\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" | sudo tee /etc/yum.repos.d/vscode.repo > /dev/null
sudo dnf install --refresh code

sudo dnf install openssl3-libs
```

Remove completely:

```sh
sudo dnf remove code
rm -rf ~/.config/Code ~/.vscode-shared ~/.vscode
```
