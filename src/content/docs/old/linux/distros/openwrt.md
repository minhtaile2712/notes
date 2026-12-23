---
title: openwrt
---

# OpenWrt

- For diff command: `apk update && apk add diffutils`

## Install

### Using Proxmox CT

- https://openwrt.org/docs/guide-user/virtualization/lxc

```sh
# https://images.linuxcontainers.org/images/openwrt/25.12/amd64/default/20260927_11:57/rootfs.tar.xz
# RECOMMENDED, this image uses eth0 as WAN. eth1 needs to be configured as LAN manually.
pct create 100 local:vztmpl/openwrt-25.12-20260927-rootfs.tar.xz \
--rootfs local-zfs:1 --ostype unmanaged \
\
--arch amd64 --features nesting=1 \
--cores 1 --memory 64 --swap 0 \
--hostname openwrt --onboot 1 --start 1 \
--net0 name=eth0,bridge=vmbr0 \
--net1 name=eth1,bridge=vmbr1

# https://downloads.openwrt.org/releases/25.12.5/targets/x86/64/openwrt-25.12.5-x86-64-rootfs.tar.gz
# this image uses eth1 as WAN and eth0 as a port of LAN bridge. It fails to resolve dns too.
pct create 100 local:vztmpl/openwrt-25.12.5-x86-64-rootfs.tar.gz \
--rootfs local-lvm:1 --ostype unmanaged \
\
--arch amd64 --features nesting=1 \
--cores 1 --memory 64 --swap 0 \
--hostname openwrt --onboot 1 --start 1 \
--net0 name=eth0,bridge=vmbr1 \
--net1 name=eth1,bridge=vmbr0
```

### Using Incus

```sh
incus create images:openwrt/25.12 openwrt-104 --network=shared-102-1-br
incus config device add openwrt-104 eth1 nic nictype=bridged parent=104-br
incus start openwrt-104
```

## Setup

- OpenWrt use eth0 for wan by default: `cat /etc/config/network`.
  Make sure it is connected to a DHCP-capable network.
- `passwd`
- `cp /etc/config/attendedsysupgrade /etc/config/attendedsysupgrade.bk`

### Configure LAN interface

```sh
cp /etc/config/network /etc/config/network.bk
uci set network.lan=interface
uci set network.lan.device='eth1'
uci set network.lan.proto='static'
uci set network.lan.ipaddr='192.168.100.1'
uci set network.lan.netmask='255.255.255.0'
uci commit network
/etc/init.d/network restart
```

### Set DHCP lease range

```sh
cp /etc/config/dhcp /etc/config/dhcp.bk
uci set dhcp.lan.start='128'
uci set dhcp.lan.limit='127'
uci commit dhcp
# /etc/init.d/dnsmasq restart
```

### Allow web interface access from WAN

```sh
uci add firewall rule
uci set firewall.@rule[-1].name='Allow-Web-UI-WAN'
uci set firewall.@rule[-1].src='wan'
uci set firewall.@rule[-1].proto='tcp'
uci set firewall.@rule[-1].dest_port='443'
uci set firewall.@rule[-1].target='ACCEPT'
uci commit firewall
/etc/init.d/firewall restart

# or
cp /etc/config/firewall /etc/config/firewall.bk
uci set firewall.@zone[1].input='ACCEPT' # default to REJECT
uci commit firewall
/etc/init.d/firewall restart
```

### Add UPnP

- https://openwrt.org/docs/guide-user/firewall/upnp/upnp_setup#setting_up_upnp_in_openwrt

```sh
 # re-login to see on the ui, start/stop on ui will truncate some configs anyway
apk update && apk add luci-app-upnp
cp /etc/config/upnpd /etc/config/upnpd.bk
uci set upnpd.config.enabled=1
uci commit upnpd
sed -i $'/upnpd_write_bool ipv6_disable \\$ipv6_disable/a\\\t\techo "ext_allow_private_ipv4=yes"' /etc/init.d/miniupnpd
/etc/init.d/miniupnpd restart
# grep ext_allow_private_ipv4 /var/etc/miniupnpd.conf # check
```

## Add route from WAN to LAN

Add a static route pointing 192.168.98.240/28 to 192.168.101.3

- Via LuCI:
  - Go to `Network` > `Routing`.
  - Click `Static IPv4 Routes` tab, click `Add`:
    - Interface: Select `lan`.
    - Target: Enter `192.168.98.240/28`.
    - Gateway: Enter `192.168.101.3`.
  - Click `Save`. Do the same for `192.168.212.0/22`.
  - Click `Save & Apply`.

- Via CLI (`/etc/config/network`):

```sh
uci add network route
uci set network.@route[-1].interface='lan'
uci set network.@route[-1].target='192.168.98.240/28'
uci set network.@route[-1].gateway='192.168.101.3'

uci add network route
uci set network.@route[-1].interface='lan'
uci set network.@route[-1].target='192.168.212.0/22'
uci set network.@route[-1].gateway='192.168.101.3'

uci commit network
/etc/init.d/network restart
```

Add a firewall zone rule allowing Inbound Forwarding
from WAN to LAN traffic for that subnet

- Via LuCI:
  - Go to `Network` > `Firewall`.
  - Click `Traffic Rules` tab, click `Add`:
    - Name: Enter `Allow-VPN-Subnet-WAN-to-LAN`.
    - Destination address: Enter `192.168.98.240/28` and `192.168.212.0/22`.
    - Keep `Source zone: wan`, `Destination zone: lan` and `Action: accept`.
  - Click `Save`. Click `Save & Apply`.

- Via CLI (`/etc/config/firewall`):

```sh
uci add firewall rule
uci set firewall.@rule[-1].name='Allow-VPN-Subnet-WAN-to-LAN'
uci set firewall.@rule[-1].src='wan'
uci set firewall.@rule[-1].dest='lan'
uci add_list firewall.@rule[-1].dest_ip='192.168.98.240/28'
uci add_list firewall.@rule[-1].dest_ip='192.168.212.0/22'
uci set firewall.@rule[-1].target='ACCEPT'
uci commit firewall
/etc/init.d/firewall restart
```

## Turn off rebind_protection

```sh
uci set dhcp.@dnsmasq[0].rebind_protection='0'
uci commit dhcp
/etc/init.d/dnsmasq restart
```

Or in LuCI: Go to `Network` > `DNS` > `Filter` tab > uncheck `Rebind protection` > `Save & Apply`.

## Not openwrt

Incus Ubuntu 24.04 ct: failed: miniupnpd is too old

```sh
apt install -y net-tools miniupnpd
cd /etc/systemd/system/ && mkdir -p miniupnpd.service.d
echo -e "[Service]\nTasksMax=16" > miniupnpd.service.d/override.conf
systemctl daemon-reload && sudo systemctl restart miniupnpd
# systemctl show miniupnpd.service | grep -i tasksmax
```

Incus Ubuntu 26.04 ct: worked

```sh
incus launch images:ubuntu/26.04 u26c-103 --network=shared-102-1-br
incus config device add u26c-103 eth1 nic nictype=bridged parent=103-br
incus shell u26c-103

tee -a /etc/netplan/10-lxc.yaml >/dev/null << EOF
    eth1:
      addresses:
        - 192.168.103.1/24
EOF
netplan apply

apt install -y dnsmasq
mv /etc/dnsmasq.conf /etc/dnsmasq.conf.bk
NET3=192.168.103
tee /etc/dnsmasq.conf >/dev/null << EOF
bind-interfaces
listen-address=$NET3.1
dhcp-range=$NET3.128,$NET3.254,12h
no-resolv
server=1.1.1.1
EOF
systemctl restart dnsmasq

apt install -y iptables
sudo nft add table ip nat
sudo nft add chain ip nat postrouting \{ type nat hook postrouting priority srcnat \; \}
sudo nft add rule ip nat postrouting ip saddr 192.168.103.0/24 masquerade

apt install -y miniupnpd
cp /etc/miniupnpd/miniupnpd.conf /etc/miniupnpd/miniupnpd.conf.bk
echo 'enable_pcp_pmp=yes' | sudo tee -a /etc/miniupnpd/miniupnpd.conf
echo 'ext_allow_private_ipv4=yes' | sudo tee -a /etc/miniupnpd/miniupnpd.conf
sudo systemctl restart miniupnpd
sudo nft insert rule inet filter forward ip saddr 192.168.103.0/24 counter accept
sudo nft insert rule inet filter forward ct state established,related accept
# nft list ruleset # check
```
