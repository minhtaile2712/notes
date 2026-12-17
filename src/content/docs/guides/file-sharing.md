---
title: File Sharing
---

Without installing any: Python \
Most familiar: Node.js

### Using Python

```sh
cd disk-images
python -m http.server # 8000
```

### Using Node.js

Serve static files

```sh
npm i -g serve
cd disk-images
serve # -l 3000
```

### Using caddy

```sh
sudo dnf install caddy --setopt=install_weak_deps=False
cd disk-images
caddy file-server -bl :8000
```
