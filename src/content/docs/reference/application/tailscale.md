---
title: tailscale
---

# Tailscale

- https://www.reddit.com/r/Tailscale/comments/1emlxaj/how_to_renew_tailscale_cert_automatically
- https://tailscale.com/docs/reference/troubleshooting/connectivity/connect-lan-failure

- Subnet routers: to access other node's local network.
- Exit nodes:
  - Route Internet traffic to other node.
  - Cannot access other node's local network.
  - Default not to use local network when using exit nodes.
- Funnel: expose a node's TCP to Internet/other node using Tailscale domain/IP address.

## Install on Ubuntu

```sh
# curl -fsSL https://tailscale.com/install.sh | sh

command -v curl >/dev/null && GET='curl -fsSL' || GET='wget -qO-'
VERSION=$(. /etc/os-release && echo "$UBUNTU_CODENAME")
$GET https://pkgs.tailscale.com/stable/ubuntu/$RELEASE.noarmor.gpg |
sudo tee /usr/share/keyrings/tailscale-archive-keyring.gpg >/dev/null
$GET https://pkgs.tailscale.com/stable/ubuntu/$RELEASE.tailscale-keyring.list |
sudo tee /etc/apt/sources.list.d/tailscale.list >/dev/null
sudo apt update && sudo apt install -y tailscale
sudo tailscale up
```

## Install on Fedora

```sh
sudo dnf config-manager addrepo --from-repofile=https://pkgs.tailscale.com/stable/fedora/tailscale.repo
sudo dnf install tailscale -y
sudo systemctl enable --now tailscaled
sudo tailscale up
```

## Subnet routers

```sh
sudo tailscale set --advertise-routes=192.168.101.0/24,192.168.100.0/24
```

## Tailscale Serve

Open Run as Administrator

```sh
tailscale serve C:\Users\User1\Downloads
tailscale serve --http=80 C:\Users\User1\Downloads

sudo tailscale serve --bg https+insecure://192.168.10.2:8006
# sudo tailscale serve off

sudo tailscale serve --bg --http=80 http://192.168.10.2:8006
# sudo tailscale serve --http=80 off

# MUX
sudo tailscale serve --bg --set-path=/tmt https+insecure://192.168.10.3:8006

tailscale serve status
tailscale serve status --json
```

## Tailscale Services

- As long as all ports on `Define a Service` page are advertised, a node can advertised more ports to use with the service.
- A node must be tagged to be used as a service host.

```sh
# https://x300-pve.cat-wall.ts.net
sudo tailscale serve --service=svc:x300-pve https+insecure://192.168.10.2:8006
# http://x300-pve.cat-wall.ts.net
sudo tailscale serve --service=svc:x300-pve --http=80 http://192.168.10.2:8006

sudo tailscale serve drain svc:tmt-pve

tailscale serve --service=svc:x300-pve --https=443 off # disable the proxy
tailscale serve --service=svc:x300-pve --http=80 off # disable the proxy
sudo tailscale serve clear svc:x300-pve # remove config for the service
tailscale serve status --json
```

## Connection

Best practice: Domain points to subnet IP.

- Local connection: Same local network AND (Tailscale off OR no subnet routers).
- Tunneled connection: Tailscale on AND use subnet routers.

```mermaid
flowchart TD
    A{{192.168.x.x\nTS on?}}
    B{{Same subnet?}}
    C{{Use Subnet?}}
    D([No connection])
    E([Local connection])
    F([Tunneled connection])
    A -->|No| B
    A -->|Yes| C
    B -->|No| D
    B -->|Yes| E
    C -->|No| B
    C -->|Yes| F
```

```sh
# https://tailscale.com/docs/reference/troubleshooting/network-configuration/lan-traffic-overlapping-subnets
ip r s t 52 # show what routes are in table 52 (tailscale0)

sudo ip ru a to 192.168.136.0/24 p 2501 lookup main # not persistent
sudo ip ru d to 192.168.136.0/24 # undo
sudo ip ru a to 192.168.100.0/24 p 2500 lookup main # not persistent
sudo ip ru d to 192.168.100.0/24 # undo
ip ru # check
ip r g 192.168.100.2 # check

# or persistent
sudo tee /etc/systemd/system/custom-ip-rules.service >/dev/null << EOF
[Unit]
Description=Custom IP rules
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
ExecStart=/bin/ip ru a to 192.168.100.0/24 p 2500 lookup main
ExecStop=/bin/ip ru d to 192.168.100.0/24 p 2500 lookup main
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
EOF
sudo systemctl enable --now custom-ip-rules.service
```

```sh
sudo ss -ulnp | grep tailscaled
sudo conntrack -L -p udp | grep 20460
```
