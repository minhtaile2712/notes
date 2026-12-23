---
title: Caddy
---

## Installation

```sh
sudo dnf install caddy --setopt=install_weak_deps=False
```

## Use cases

### Serve static files

```sh
cd disk-images
caddy file-server -bl :8000
```
