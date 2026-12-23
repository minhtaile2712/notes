---
title: tls-certificates
---

# TLS certificates

For a one-time certificate issuance, use [go-acme/lego](https://go-acme.github.io/lego/references/ref-flags/):

```sh
CLOUDFLARE_DNS_API_TOKEN=cfat_ \
lego run \
--accept-tos \
--domains *.test.ff.io.vn,test.ff.io.vn \
--email minhtaile2712@gmail.com \
--server letsencrypt-staging \
--dns cloudflare
```

WARNING! PRODUCTION!!!:

```sh
CLOUDFLARE_DNS_API_TOKEN=cfat_ \
lego run \
--accept-tos \
--domains *.test.ff.io.vn,test.ff.io.vn \
--email minhtaile2712@gmail.com \
--dns cloudflare
```

## provider

google
let's encrypt
ssl.com
zerossl
