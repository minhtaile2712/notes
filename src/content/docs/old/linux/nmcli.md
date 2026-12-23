---
title: nmcli
---

# nmcli

- `man 5 nm-settings-nmcli`
- https://networkmanager.dev/docs/api/latest/settings-ipv4.html
- `ipv4.method` defaults to `auto`.
- If `ipv4.method` is `shared`, `ipv4.addresses` will default to `10.42.x.0/24`.

```sh
ls /etc/NetworkManager/system-connections/ # manually created
ls /run/NetworkManager/system-connections/ # auto created

# find interface name
nmcli c s "Wired connection 1" | grep connection.interface-name

# Remove `Wired connection 1` manually create this file, fix it
sudo nano /etc/lib/NetworkManager/no-auto-default.state
sudo systemctl restart NetworkManager

nmcli c s # nmcli connection show
nmcli c a # nmcli connection add
nmcli c m # nmcli connection modify
nmcli c d # nmcli connection down
nmcli c de # nmcli connection delete

nmcli r w # nmcli radio wifi
nmcli d w l # nmcli dev wifi list
nmcli d w c # nmcli dev wifi connect
```

## Use wifi

```sh
nmcli r w on # turn on
nmcli r w # check

nmcli d w l # list wifi
nmcli d w c "B Home F3.1_5G" # connect
nmcli d w c "B Home F3.1_5G" --ask # new
nmcli d w l # check

nmcli c s # show known
nmcli c de "B Home F3.1_5G" # forget
```

## Use bridge

```sh
# Create a bridge
IF=enp0s13f0u3u4
BR=shared-102-br
nmcli c a type bridge ifname $BR con-name $BR \
bridge.stp no bridge.forward-delay 0 \
\
ipv4.method shared ipv4.addresses 192.168.102.1/24
# ipv4.method manual ipv4.addresses 192.168.100.3/24 ipv4.gateway 192.168.100.1 ipv4.dns "1.1.1.1 1.0.0.1"
# ipv4.method disabled ipv6.method disabled

# Attach an interface to a bridge
nmcli c a type ethernet ifname $IF con-name b-$IF master $BR
nmcli c u b-$IF
```

## Use interface

```sh
IF=enp0s13f0u3u4
nmcli c a type ethernet ifname $IF con-name $IF \
\
ipv4.method shared ipv4.addresses 192.168.102.1/24
# ipv4.method manual ipv4.addresses 192.168.100.3/24 ipv4.gateway 192.168.100.1 ipv4.dns "1.1.1.1 1.0.0.1"
# ipv4.method disabled ipv6.method disabled
nmcli c u $IF
```

## Check

```sh
ps aux | grep dnsmasq
sudo cat /var/lib/NetworkManager/dnsmasq-br0.leases # check leases

/usr/sbin/dnsmasq \
--conf-file=/dev/null \
--no-hosts \
--keep-in-foreground \
--bind-interfaces \
--except-interface=lo \
--clear-on-reload \
--strict-order \
--listen-address=192.168.20.1 \
--dhcp-range=192.168.20.10,192.168.20.254,3600 \
--dhcp-leasefile=/var/lib/NetworkManager/dnsmasq-br0.leases \
--pid-file=/run/nm-dnsmasq-br0.pid \
--conf-dir=/etc/NetworkManager/dnsmasq-shared.d
```

## Other

```sh
nmcli c m $CON connection.autoconnect no # not tested
nmcli c m $CON connection.autoconnect-retries 0 # not tested
```
