---
title: wireguard
---

# wireguard

Server

```sh
sudo apt install -y wireguard

wg genkey | tee privatekey | wg pubkey > publickey

sudo ip link add wg0 type wireguard
sudo ip addr add dev wg0 10.0.0.1/24
sudo wg set wg0 private-key ./privatekey listen-port 51820
sudo ip link set wg0 up

sudo wg set wg0 peer $vm2PublicKey allowed-ips 10.0.0.2/32
sudo wg set wg0 peer $vm3PublicKey allowed-ips 10.0.0.3/32
sudo wg set wg0 peer $vm4PublicKey allowed-ips 10.0.0.4/32

sudo wg
```

Then enable [IP forwarding](/linux/networking#ip-forwarding)

Clients

```sh
sudo apt install -y wireguard

wg genkey | tee privatekey | wg pubkey > publickey

sudo ip link add wg0 type wireguard
sudo ip addr add dev wg0 10.0.0.2/24
sudo wg set wg0 private-key ./privatekey listen-port 51820
sudo ip link set wg0 up

wg set wg0 peer $vm1PublicKey \
endpoint $vm1PublicIp:51820 \
allowed-ips 10.0.0.0/24 \
persistent-keepalive 25
```

https://ifconfig.me/
deb http://archive.debian.org/debian buster-backports main

Sample for clients

```
[Interface]
PrivateKey = <PrivateKey>
Address = 10.0.0.2/24

[Peer]
PublicKey = <PublicKey>
Endpoint = 27.71.27.49:51820
AllowedIPs = 10.0.0.0/24
PersistentKeepalive = 25
```
