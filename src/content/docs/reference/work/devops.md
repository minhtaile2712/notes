---
title: devops
---

# Work DevOps

```sh
# Dev
https://rke.dev.t-idc.net/ # Rancher
vpn.dev.tmtco.org # VPN

# Prod
https://rke.t-idc.net/ # Rancher
vpn.projects.tmtco.org # VPN

https://openobserve.rke.projects.tmtco.org
# root@openobserve.rke.projects.tmtco.org|Rm7X9Yj*web9g^kR

http://seq.global.seq.wion.tmtco.org:5341
# admin|CeCUrP1Vun8Bdzmq

https://api-v2.wionpos.com # Gateway

# Fix log range issue
https://rke.t-idc.net/v3/preferences/logs-range
```

## Facts

- Cannot create projects.
- Can delete projects.
- Can create namespaces within projects.

## Get KubeConfig file

- Go to [Rancher](https://rke.dev.t-idc.net/dashboard/c/c-m-6lrrf8rc/explorer#cluster-events).
- At the top navbar, on the right side, click `Download KubeConfig`.
- Open downloaded file, delete whole key `certificate-authority-data`.

## Configure k8s ingress

```sh
*.rke.app.dev.tmtco.org
cert-manager.io/cluster-issuer=letsencrypt-dns
nginx

*.public.rke.app.dev.tmtco.org
cert-manager.io/cluster-issuer=letsencrypt-http
cert-manager.io/cluster-issuer=letsencrypt-dns
nginx-wan

CNAME to public.rke.app.dev.tmtco.org
cert-manager.io/cluster-issuer=letsencrypt-http
nginx-wan
```

## Notes

```
@all trên cụm tmt-projects (rke.t-idc.net) có những quy đinh mới về domain. mọi người check lại các domain giúp em nhé.
Cụm tmt-projects quy hoạch lại tên miền (ingress)
- Tên miền local: `*.rke.projects.tmtco.org`
  - Annotation tạo SSL: cert-manager.io/cluster-issuer=letsencrypt-dns
  - Set IngressClassName: nginx
- Tên miền public: `*.public.rke.projects.tmtco.org`
  - Annotation tạo SSL: cert-manager.io/cluster-issuer=letsencrypt-dns
  - Set IngressClassName: nginx-wan
- Những tên miền ngoài thì cấu hình CNAME về `public.rke.projects.tmtco.org`
  - Annotation tạo SSL: cert-manager.io/cluster-issuer=letsencrypt-http
  - Set IngressClass: nginx-wan

có những domain bên ngoài đang set record A mọi người chuyển về CNAME giúp em để khi bên em đổi IP sẽ ko bị ảnh hưởng
```
