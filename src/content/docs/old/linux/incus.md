---
title: incus
---

# incus

https://linuxcontainers.org/incus/docs/main/tutorial/first_steps/

- Storage backend `dir` location: `/var/lib/incus/storage-pools/default`.

## Install on Fedora

```sh
sudo dnf install incus # install incus
sudo systemctl enable --now incus.socket # start incus daemon (service)
sudo usermod -aG incus-admin $USER # add user to group to run incus without sudo
incus admin init # run this AFTER relogin

# required for using containers
echo "root:100000:65536" | sudo tee -a /etc/subuid
echo "root:100000:65536" | sudo tee -a /etc/subgid
sudo systemctl restart incus

# required for using default bridge `incusbr0`
sudo firewall-cmd --zone=trusted --add-interface=incusbr0 --permanent
sudo firewall-cmd --reload
# sudo firewall-cmd --zone=trusted --list-interfaces # check
```

## Usage

```sh
# search images
incus image list images: architecture=x86_64 ubuntu
incus image list images: desktop

# launch a container (create and run a container)
incus launch images:ubuntu/26.04 u26c
incus shell u26c # open shell to run commands in that container

# launch a vm (create and run a vm)
incus launch images:ubuntu/26.04/desktop u26g --vm \
-c limits.cpu=2 -c limits.memory=4GiB \
--console=vga # specifying this requires package spice-gtk-tools or virt-viewer
incus console u26g --type vga # or start that console later

incus list # list instances
incus info u26 # query information about instance
incus start u26 # --console=vga
incus stop u26
incus delete u26 # --force

incus config show u26c # check current configuration of instance
incus config set u26c limits.memory=128MiB # update the configuration while running
incus config show u26c # check

# configure the size of the root disk device for a VM
incus exec u26g -- df -h
incus config device override u26g root size=30GiB
incus restart u26g
incus exec u26g -- df -h

# other
incus exec u26 -- free -m # check memory usage of instance
incus exec u26 -- nproc # check number of CPUs of instance



# access the files from instance
incus file pull u26/etc/hosts .
echo "1.2.3.4 my-example" >> hosts && incus file push hosts u26/etc/hosts
incus file pull u26/var/log/syslog - | less

# need keeping `incus console u26g --type vga` running
spicy --uri=spice+unix:///home/user1/.config/incus/sockets/1782800005.spice # spice-gtk-tools
remote-viewer spice+unix:///home/user1/.config/incus/sockets/890297181.spice # virt-viewer
ls -l ~/.config/incus/sockets/

incus storage info default
```

## Incus networking

```sh
# list available networks (managed and unmanaged)
incus network list

# show devices of profile `default`
incus profile device show default

# change default network
incus profile device set default eth0 network=incusbr0 # managed to managed
incus profile device set default eth0 parent=vmbr0 # unmanaged to unmanaged
# change default network
incus profile device remove default eth0 # from managed/unmanaged
incus profile device add default eth0 nic network=incusbr0 # to managed
incus profile device add default eth0 nic nictype=bridged parent=vmbr0 # to unmanaged

# create default bridge
incus network create incusbr0 # or
incus network create incusbr0 \
  ipv4.address=10.10.10.1/24 \
  ipv4.nat=true \
  ipv6.address=none

# or use it when needed
incus launch images:ubuntu/24.04 myvm --network incusbr0

# or change one of existing instance
incus config device override u26c eth0 network=incusbr0 # managed to managed
incus config device override u26c eth0 parent=vmbr0 # unmanaged to unmanaged

# or add additional unmanaged
incus config device add u26c eth1 nic nictype=bridged parent=vmbr0
# or add additional managed
incus config device add u26c eth1 nic network=incusbr0 # incus network attach incusbr0 u26c eth1
```

## Guide

Install incus

```sh
sudo dnf install incus
sudo systemctl enable --now incus.socket
sudo usermod -aG incus-admin $USER
```

Reboot. Then configure incus

```sh
incus admin init

sudo firewall-cmd --zone=trusted --add-interface=incusbr0 --permanent
sudo firewall-cmd --reload

echo "root:100000:65536" | sudo tee -a /etc/subuid
echo "root:100000:65536" | sudo tee -a /etc/subgid
sudo systemctl restart incus
```

Create and run the container

```sh
incus launch images:ubuntu/26.04 u26c
```

Run `incus shell u26c` to open shell to configure the container

```sh
# install VPN
command -v curl >/dev/null && GET='curl -fsSL' || GET='wget -qO-'
FILE=kerio-control-vpnclient-9.6.1-9227-linux-amd64.deb
$GET https://cdn.kerio.com/dwn/control/control-9.6.1-9227/$FILE > $FILE
sudo apt update && sudo apt install -y ./$FILE
# vpn.projects.tmtco.org|tailm|<password>
sudo mkdir -p /etc/systemd/system/kerio-kvc.service.d
echo -e "[Install]\nAlias=" | sudo tee /etc/systemd/system/kerio-kvc.service.d/override.conf
sudo systemctl enable kerio-kvc
$GET https://rke.t-idc.net # test

# enable routing
apt install -y nftables
cat >> /etc/nftables.conf << EOF
table ip nat {
	chain postrouting {
		type nat hook postrouting priority srcnat; policy accept;
		oifname kvnet masquerade
	}
}
EOF
nft -f /etc/nftables.conf
```

On host, add the routes

```sh
sudo tee /etc/systemd/system/add-routes.service << 'EOF'
[Unit]
Description=Add routes
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
Environment="HOST=172.29.142.129"
Environment="SUBNET1=192.168.98.240/28"
Environment="SUBNET2=192.168.212.0/22"
ExecStart=/bin/ip r r $SUBNET1 via $HOST
ExecStart=/bin/ip r r $SUBNET2 via $HOST
ExecStop=-/bin/ip r d $SUBNET2
ExecStop=-/bin/ip r d $SUBNET1
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
EOF
sudo systemctl enable --now add-routes.service
```
