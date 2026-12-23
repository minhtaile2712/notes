---
title: cloudflared
---

# cloudflared

## TryCloudflare (Quick Tunnels)

```sh
cloudflared tunnel --url http://localhost:8080
```

## one.dash.cloudflare.com

- WARP Connector (Linux server/VM)
- cloudflared
- Cloudflare One Agent

```sh
TOKEN="eyJh"
cloudflared tunnel run --token $TOKEN

cloudflared service install $TOKEN
cloudflared service uninstall

cloudflared access rdp --hostname rdp.cc.io.vn --url rdp://localhost:33890
```

## links

```sh
curl -L --output cloudflared.deb https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64.deb &&
sudo dpkg -i cloudflared.deb &&
sudo cloudflared service install $TOKEN
```
