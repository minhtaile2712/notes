---
title: uptime-kuma
---

# uptime-kuma

```sh
docker run -d --restart=unless-stopped -p 3001:3001 -v uptime-kuma:/app/data --name uptime-kuma louislam/uptime-kuma:1
```

```yaml
services:
  uptime-kuma:
    image: louislam/uptime-kuma:1
    restart: unless-stopped
    ports:
      - '3001:3001'
    volumes:
      - uptime-kuma:/app/data

volumes:
  uptime-kuma:
```
