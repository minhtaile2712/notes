---
title: podman
---

# Podman

- https://docs.podman.io/en/latest/markdown/podman-run.1.html#volume-v-source-volume-host-dir-container-dir-options
- Package `podman` is pre-installed on Fedora.
- Package `podman-docker` provides `/usr/bin/docker`.
- Package `podman-compose` provides `/usr/bin/podman-compose`.

## Setup on Fedora

```sh
echo 'unqualified-search-registries = ["docker.io"]' |
sudo tee /etc/containers/registries.conf.d/99-unqualified.conf

sudo dnf install -y podman-compose
sudo sed -i.bk '/^\[engine\]/a compose_warning_logs = false' \
/usr/share/containers/containers.conf # supress warning

sudo dnf install -y podman-docker
sudo touch /etc/containers/nodocker # supress warning
```

Additionally, we can install Podman Desktop in flatpak user. After opening, skip initialization.
