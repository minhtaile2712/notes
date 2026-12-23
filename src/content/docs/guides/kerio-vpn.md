---
title: Kerio VPN
---

There is no `Kerio Control VPN Client` `.rpm` package for Fedora.

Solution: Extract and use files in `.deb` package for Ubuntu.

## Installation

Run:

```sh
nano install-kerio-kvc.sh
```

Copy and paste this content and save:

```sh
#!/usr/bin/env bash
set -euo pipefail

sudo dnf install -y libxcrypt-compat

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"; unset PASSWORD XOR' EXIT
cd "$WORK"

read -rp "server: [vpn.projects.tmtco.org] " SERVER
SERVER="${SERVER:-vpn.projects.tmtco.org}"
read -rp "username: " USERNAME; read -srp "password: " PASSWORD; echo
XOR=$(printf '%s' "$PASSWORD" | od -An -v -tu1 | awk '{for(i=1;i<=NF;i++) printf "%02x", xor($i,85)}')
case "$SERVER" in *:*) HOST=${SERVER%%:*}; PORT=${SERVER##*:} ;; *) HOST=$SERVER; PORT=4090 ;; esac

FP=$(echo | openssl s_client -connect "${HOST}:${PORT}" 2>/dev/null |
openssl x509 -fingerprint -md5 -noout | sed 's/.*=//') || true
[ -n "$FP" ] || { echo "could not fetch fingerprint" >&2; exit 1; }

sudo install -m 0600 /dev/null /etc/kerio-kvc.conf
sudo tee /etc/kerio-kvc.conf >/dev/null <<EOF
<config>
  <connections>
    <connection type="persistent">
      <server>${HOST}</server>
      <port>${PORT}</port>
      <username>${USERNAME}</username>
      <password>XOR:${XOR}</password>
      <fingerprint>${FP}</fingerprint>
      <active>1</active>
    </connection>
  </connections>
</config>
EOF

LINK=https://cdn.kerio.com/dwn/control/control-10.0.1-9439/kerio-control-vpnclient-10.0.1-9439-linux-amd64.deb
curl -fLO $LINK
ar -x ${LINK##*/} && tar -xf data.tar.xz
sudo install -m 0755 usr/lib/*.so* /usr/lib64/ && sudo ldconfig
sudo install -m 0755 usr/sbin/kvpncsvc /usr/sbin/kvpncsvc

sudo mkdir -p /var/log/kerio-kvc
LIBDIR=/var/lib/kerio-control-vpn
sudo mkdir -p $LIBDIR
sudo ln -sfn /var/log/kerio-kvc $LIBDIR/logs

sudo cp lib/systemd/system/kerio-kvc.service /etc/systemd/system/kerio-kvc.service
sudo mkdir -p /etc/systemd/system/kerio-kvc.service.d
echo -e "[Install]\nAlias=\n[Service]\nExecStart=\nExecStart=/usr/sbin/kvpncsvc $LIBDIR" |
sudo tee /etc/systemd/system/kerio-kvc.service.d/override.conf >/dev/null
sudo systemctl daemon-reload
sudo systemctl enable kerio-kvc
sudo systemctl restart kerio-kvc
```

Run:

```sh
chmod +x install-kerio-kvc.sh
./install-kerio-kvc.sh
```

It will prompt for server url, press Enter to accept the default value. \
Then it will prompt for **TMT account** username and password.

Wait a few seconds for the connection to be established. \
Run `ip a s kvnet` to check if `kvnet` interface has been assigned with an IP address.

Run `curl rke.t-idc.net` or open [rke.t-idc.net](https://rke.t-idc.net) in browser to check.

## Install on Ubuntu

If use container, make sure to passthrough `/dev/net/tun`:

- Proxmox VE CT: Resources > Add > Device Passthrough: `/dev/net/tun`.
- LXC CT: see [this](/linux/lxc#passthrough-devnettun-device).

```sh
command -v curl >/dev/null && GET='curl -fsSL' || GET='wget -qO-'
FILE=kerio-control-vpnclient-9.6.1-9306-p1-linux-amd64.deb
$GET https://cdn.kerio.com/dwn/control/control-9.6.1-9306/$FILE > $FILE
sudo apt update && sudo apt install -y ./$FILE
# vpn.projects.tmtco.org|tailm|<password>
sudo mkdir -p /etc/systemd/system/kerio-kvc.service.d
echo -e "[Install]\nAlias=" | sudo tee /etc/systemd/system/kerio-kvc.service.d/override.conf >/dev/null
sudo systemctl enable kerio-kvc
$GET https://rke.t-idc.net # test
```
