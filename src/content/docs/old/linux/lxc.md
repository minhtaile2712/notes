---
title: lxc
---

# lxc

https://images.linuxcontainers.org/
https://linuxcontainers.org/lxc/getting-started/
https://fedoraproject.org/wiki/LXC
https://linuxcontainers.org/lxc/manpages/man5/lxc.conf.5.html

- NEBD: Not Exist By Default
- `~/.config/lxc/lxc.conf` (NEBD): system configuration for user CT.
- `/etc/lxc/lxc.conf` (NEBD): system configuration for root CT.
- `~/.config/lxc/default.conf` (NEBD): container configuration template for new user CT.
- `/etc/lxc/default.conf`: container configuration template for new root CT.
- `~/.local/share/lxc/ct1/config`: container configuration of a user CT.
- `/var/lib/lxc/ct1/config`: container configuration of a root CT.
- Proxmox VE saves container configuration for CTs at `/etc/pve/lxc/`.

## Create a LXC on Debian

Unprivileged Containers as a User

Use lxcbr0

```sh
sudo apt install --no-install-recommends lxc
install -m 644 -D /etc/lxc/default.conf ~/.config/lxc/default.conf
echo -e "lxc.idmap = u 0 100000 65536\nlxc.idmap = g 0 100000 65536" >> ~/.config/lxc/default.conf
sudo apt install uidmap -y
sed -i 's/lxc.apparmor.profile.*/lxc.apparmor.profile = unconfined/' ~/.config/lxc/default.conf
# lxc-create ct1 --template download -- --dist ubuntu --release noble --arch amd64
chmod o+x ~ && chmod o+x ~/.local && chmod o+x ~/.local/share
echo "$(id -un) veth lxcbr0 10" | sudo tee -a /etc/lxc/lxc-usernet
# lxc-start ct1 -F
```

## Create a LXC on Fedora

Unprivileged Containers as a User.

- Fact: `/etc/sysconfig/lxc` sources `/etc/sysconfig/lxc-net`.

### Create a LXC on Fedora using lxcbr0 bridge

```sh
sudo dnf install lxc -y
install -m 644 -D /etc/lxc/default.conf ~/.config/lxc/default.conf
echo -e "lxc.idmap = u 0 524288 65536\nlxc.idmap = g 0 524288 65536" >> ~/.config/lxc/default.conf
# lxc-create ct1 --template download -- --dist ubuntu --release noble --arch amd64
chmod o+x ~ && chmod o+x ~/.local/share
echo "$(id -un) veth lxcbr0 10" | sudo tee -a /etc/lxc/lxc-usernet
sudo systemctl enable --now lxc-net
sudo firewall-cmd --zone=trusted --add-interface=lxcbr0 --permanent
sudo firewall-cmd --reload
# sudo firewall-cmd --zone=trusted --list-interfaces # check
# lxc-start ct1 # -F # foreground
```

### Create a LXC on Fedora using existing bridge

```sh
sudo dnf install lxc -y
install -m 644 -D /etc/lxc/default.conf ~/.config/lxc/default.conf
echo -e "lxc.idmap = u 0 524288 65536\nlxc.idmap = g 0 524288 65536" >> ~/.config/lxc/default.conf
BR=br0 # CHANGE ME
sudo sed -i "s/lxc.net.0.link.*/lxc.net.0.link = $BR/" ~/.config/lxc/default.conf
# lxc-create ct1 --template download -- --dist ubuntu --release resolute --arch amd64
chmod o+x ~ && chmod o+x ~/.local/share
echo "$(id -un) veth $BR 10" | sudo tee -a /etc/lxc/lxc-usernet
# lxc-start ct1 # -F # foreground
```

## Work with containers

```sh
lxc-ls --fancy
lxc-info ct1
lxc-attach ct1 # attach and create user1

lxc-console ct1 # type <Ctrl+a q> to exit

lxc-stop ct1
lxc-destroy ct1
```

## others

```sh
cat /etc/subuid
cat /etc/subgid

lxc-checkconfig

systemctl --user list-units --type=scope
systemctl --user status lxc-ct1-0.scope

cat /var/lib/misc/dnsmasq.lxcbr0.leases
```

## auto start

```sh
echo "lxc.start.auto = 1" >> ~/.local/share/lxc/ct1/config
```

## `/dev/net/tun` Passthrough

Do this before [installing Kerio Control VPN](/work/agents#install-kerio-vpn), Tailscale,...

```sh
cat >> ~/.local/share/lxc/ct1/config << EOF
lxc.cgroup2.devices.allow = c 10:200 rwm
lxc.mount.entry = /dev/net/tun dev/net/tun none bind,create=file
EOF
```
