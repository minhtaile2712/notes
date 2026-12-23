---
title: alpine
---

# Alpine Linux

## About Alpine Linux services

- In `Alpine Linux`, service files are located in `/etc/init.d/`.
- `rc-service` runs these scripts directly to start/stop/status services.
- `rc-update` creates symlinks of these in `/etc/runlevels/default/` for auto start.

```sh
rc-service service-name start # run service
rc-service service-name status
rc-service service-name stop

rc-update add service-name # add service to startup
rc-update add sysctl boot # run this when using Proxmox LXC Container
rc-update del service-name # remove service from startup

rc-update show
rc-update show default
rc-update show boot

rc-status # list services
```

## Installation

Login as `root` without password. Run `setup-alpine`.

```sh
# restart network
setup-interfaces -ar
```

## Tasks

### Upgrade to latest release

https://wiki.alpinelinux.org/wiki/Include:Upgrading_to_latest_release

```sh
sed -i 's/v3.22/v3.23/g' /etc/apk/repositories
apk update
apk add --upgrade apk-tools
apk upgrade --available

sync
reboot
```

### Install SSH server

https://wiki.alpinelinux.org/wiki/Setting_up_a_SSH_server

```sh
apk add openssh
rc-update add sshd
# vi /etc/ssh/sshd_config
rc-service sshd start
```

### Install Tailscale

```sh
cat /etc/apk/repositories # Check community repo
apk update
apk add tailscale
rc-service tailscale start
rc-update add tailscale
tailscale up
```

### Enable IP forwarding

```sh
cp /etc/sysctl.conf /etc/sysctl.conf.bk
cat >> /etc/sysctl.conf << EOF
net.ipv4.ip_forward = 1
net.ipv6.conf.all.forwarding = 1
EOF
rc-update add sysctl boot
```

### Add MASQUERADE

```sh
apk add iptables
iptables -t nat -A POSTROUTING -s 192.168.100.0/24 -j MASQUERADE
rc-service iptables save
rc-update add iptables
```

### Add DHCP function

```sh
apk add dnsmasq
cp /etc/dnsmasq.conf /etc/dnsmasq.conf.bk
cat >> /etc/dnsmasq.conf << EOF
interface=eth0
dhcp-range=192.168.100.128,192.168.100.254,12h
EOF
rc-update add dnsmasq
```
