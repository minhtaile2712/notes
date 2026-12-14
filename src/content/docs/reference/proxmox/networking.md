---
title: networking
---

# PVE Networking

## Pin interface name

```sh
# https://manpages.debian.org/trixie/udev/systemd.link.5.en.html
# Add whitespace-separated list of MAC addresses
nano /usr/local/lib/systemd/network/50-pmx-nic0.link
```

## Upload custom certificate

- On Web UI, go to `Datacenter` > node_name > `System` > `Certificates`, click `Upload Custom Certificate`.
- Then on terminal, `systemctl restart pveproxy`.
- Location: `/etc/pve/local/pveproxy-ssl.key`, `/etc/pve/local/pveproxy-ssl.pem`.

## Configure CT network

```sh
# enable ping for non-root users
sudo setcap cap_net_raw+p /usr/bin/ping

# prevent /etc/resolv.conf from being overwritten by host
sudo touch /etc/.pve-ignore.resolv.conf
sudo rm /etc/resolv.conf
reboot

# make use of search domain on U26 CTs
sudo mkdir -p /etc/systemd/network/eth0.network.d/
echo -e "[DHCP]\nUseDomains=yes" | sudo tee /etc/systemd/network/eth0.network.d/use-domains.conf
sudo systemctl restart systemd-networkd
```

## Configure host network

```sh
nano /etc/network/interfaces
ifreload -a # apply
```

Host depends on other for Internet access:

```sh
auto vmbr0
iface vmbr0 inet static
	address 192.168.100.2/24
	gateway 192.168.100.1
	bridge-ports none
	bridge-stp off
	bridge-fd 0

iface nic1 inet manual

auto vmbr1
iface vmbr1 inet manual
	bridge-ports nic1
	bridge-stp off
	bridge-fd 0
```

Host has Internet access, NAT for CTs/VMs:

```sh
iface nic0 inet manual

auto vmbr0
iface vmbr0 inet dhcp
	bridge-ports nic0
	bridge-stp off
	bridge-fd 0

auto vmbr1
iface vmbr1 inet static
	address 192.168.100.1/24
	bridge-ports none
	bridge-stp off
	bridge-fd 0
	post-up  echo 1 > /proc/sys/net/ipv4/ip_forward
	post-up  iptables -t nat -A POSTROUTING -s 192.168.100.0/24 -j MASQUERADE
	pre-down iptables -t nat -D POSTROUTING -s 192.168.100.0/24 -j MASQUERADE
```

Use DHCP on an interface but prevent DNS change at /etc/resolv.conf:

```sh
# https://forum.proxmox.com/threads/configure-gateway-and-dns-for-lxc.146490/post-662577
echo 'make_resolv_conf() { :; }' > /etc/dhcp/dhclient-enter-hooks.d/leave_my_resolv_conf_alone
chmod +x /etc/dhcp/dhclient-enter-hooks.d/leave_my_resolv_conf_alone
```

Change greeting message after configuring network

```sh
nano /etc/hosts # change greeting message
nano /etc/issue # change greeting message
```

## Create a custom router CT

On dnsmasq host

```sh
apt update && apt install -y dnsmasq
mv /etc/dnsmasq.conf /etc/dnsmasq.conf.bk
NET3=192.168.103
tee /etc/dnsmasq.conf << EOF
bind-interfaces
listen-address=$NET3.1
dhcp-range=$NET3.128,$NET3.254,12h
no-resolv
server=1.1.1.1

#server=/cat-wall.ts.net/100.100.100.100
#dhcp-option=15,cat-wall.ts.net
#dhcp-option=3,$NET3.1 # change gateway
#dhcp-option=121,0.0.0.0/0,$NET3.1,100.64.0.0/10,$NET3.3
EOF
systemctl restart dnsmasq

mkdir -p /etc/systemd/network/eth0.network.d/
HOST=192.168.101.3
SUBNET=100.64.0.0/10
echo -e "[Route]\nDestination=$SUBNET\nGateway=$HOST" |
tee /etc/systemd/network/eth0.network.d/add-ts-route.conf
systemctl restart systemd-networkd
```

On Tailscale host or VPN host, enable [IP masquerading](/linux/networking#ip-masquerading).

On client hosts:

- If inherit Tailscale, add [route](/linux/networking#add-route) to Tailscale host,
  then `search cat-wall.ts.net`.
- If inherit VPN, add [route](/linux/networking#add-route) to VPN host.
