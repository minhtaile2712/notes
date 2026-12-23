---
title: docker-engine
---

# Docker Engine

Keywords: docker daemon, dockerd

## Install

### Install on Ubuntu

```sh
wget -qO- https://download.docker.com/linux/ubuntu/gpg |
sudo tee /etc/apt/keyrings/docker.asc >/dev/null
sudo tee /etc/apt/sources.list.d/docker.sources << EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt update && sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker $USER
```

### Install on Fedora

```sh
sudo dnf config-manager addrepo --from-repofile https://download.docker.com/linux/fedora/docker-ce.repo
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker.socket
sudo usermod -aG docker $USER
```

### Limit Docker resource usage

- https://docs.docker.com/engine/daemon/#configuration-file
- https://docs.docker.com/reference/cli/dockerd/#daemon-configuration-file

```sh
sudo tee /etc/docker/daemon.json >/dev/null << EOF
{
  "builder": {
    "gc": {
      "defaultKeepStorage": "32GB",
      "enabled": true
    }
  }
}
EOF
sudo systemctl restart docker
```

## Configuring remote access

https://docs.docker.com/engine/daemon/remote-access/

```sh
# cat /lib/systemd/system/docker.service

sudo systemctl edit docker.service
### Paste this and save
[Service]
ExecStart=
ExecStart=/usr/bin/dockerd -H fd:// -H tcp://0.0.0.0:2375
###
systemctl cat docker.service # Check

# invalid cache, re-read the unit configuration files from disk
sudo systemctl daemon-reload
sudo systemctl restart docker.service

# confirm it's listening on the correct ports
sudo ss -tlpn | grep dockerd
```
