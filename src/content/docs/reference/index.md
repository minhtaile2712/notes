---
title: reference
---

# Notes

How to reset Chrome sync data
https://knowledge.workspace.google.com/kb/how-to-reset-chrome-sync-data-000006851

How to create tables: `|a|\n|-|`.

<a data-flickr-embed="true" href="https://www.flickr.com/photos/134810804@N02/53320285815/in/dateposted-public/" title="Tom"><img src="https://live.staticflickr.com/65535/53320285815_807577e6fe.jpg" width="500" height="500" alt="Tom"/></a><script async src="//embedr.flickr.com/assets/client-code.js" charset="utf-8"></script>

Mills frank & Mark Jennifer

https://book.systemsapproach.org/

https://rodriguez-jose.com/2024/01/31/advanced-network-programming-using-go/

https://www.reddit.com/r/golang/comments/1dow6u8/is_there_a_demand_for_go_developers_with_network/

https://letsencrypt.org/2025/01/30/scaling-rate-limits/

https://en.wikibooks.org/wiki/Bourne_Shell_Scripting/Variable_Expansion

```
ip -4 a
vim /etc/cloud/cloud.cfg.d/90_dpkg.cfg
vim /etc/cloud/cloud.cfg.d/99-growpart.cfg
ip -4 a
ip l
dhcpcd
ping google.com
vim /etc/resolv.conf
ip r
ip r del default via 192.168.200.1
ip r
ping google.com
ip r del default vaif 192.169.200.1
ip r del default via 192.169.200.1
ip r
ip r del default via 192.168.200.1
ip r
ip -4 a
vim /etc/resolv.conf
:q
rm -rf  /etc/resolv.conf
sudo ln -s /run/systemd/resolve/resolv.conf  /etc/resolv.conf
vim /etc/resolv.conf
vim /etc/hosts
sudo -i
cat /dev/null > ~/.bash_history
init 0



If you don't plan to use High Availability (HA) you can disable the following and reduce the amount of writes to your SSD.

systemctl disable pve-ha-lrm

systemctl disable pve-ha-crm

systemctl disable corosync.service

systemctl disable pvesr.timer

I use consumer SSD just fine with Proxmox for years with minimal wear
```

Ngay ky HDLD chinh thuc 03/05/2021

```
In: 2048 2.5 on Out: rdp 2.5 dp 1.5 on 3840
In: 2560 2.0 on Out: rdp 2.0 dp 1.5 on 3840
In: 5120 1.0 on Out: rdp 1.0 dp 1.5 on 3840

In: 1844 2.5 on Out: rdp 2.5 dp 1.66 on 3840
In: 2304 2.0 on Out: rdp 2.0 dp 1.66 on 3840
In: 3072 1.5 on Out: rdp 1.5 dp 1.66 on 3840
In: 4608 1.0 on Out: rdp 1.0 dp 1.66 on 3840


Good:
In: 1536 2.5 on Out: rdp 2.5 dp 2.0 on 3840
In: 1920 2.0 on Out: rdp 2.0 dp 2.0 on 3840
In: 2560 1.5 on Out: rdp 1.5 dp 2.0 on 3840
In: 3840 1.0 on Out: rdp 1.0 dp 2.0 on 3840
This give In 3840 and correct scale

In: 2304 2.0 on Out: rdp 2.0 dp 2.5 on 3840
In: 4608 1.0 on Out: rdp 1.0 dp 2.5 on 3840

In: 3072 2.0 on Out: rdp 2.0 dp 1.25 on 3840

3840*2/1.25=6144
3840*2/1.50=5120***
3840*2/1.66=4608
3840*2/2.00=3840
3840*3/2.5=4608



4k YCbCr 4:4:4 10 bits 30Hz
4k YCbCr 4:4:4 8 bits 60Hz
4k RGB 10 bits 30Hz
4k RGB 8 bits 60Hz
4k YCbCr 4:2:0 10 bits 60Hz
```

478
400
334
1920 scale 0.8

Toan, Tieng Viet: Thu 6 15h, CN 16h15
Phap: Thu 3 17h15, Thu 5 17h15
T.Anh: ? Sap toi hoc kem.

Toan: hk1 8d, gk1
TV: hk1 9d, gk1
Lich su, Dia ly: hk1 7d
Khoa hoc: hk1 8d
T phap: hk1 9d

TiengAnh:?

- Old: 79-766-27007: Thành phố Hồ Chí Minh, Quận Tân Bình, Phường 15.
- New: 79-27007: Thành phố Hồ Chí Minh, Phường Tân Sơn.
- 178/15 Đường Phạm Văn Bạch.
- Old: 46-475-19774: Thành phố Huế, Quận Phú Xuân, Phường Kim Long.
- New: 46-19774: Thành phố Huế, Phường Kim Long.
- 21 Đường Phạm Thị Liên

irm/iwr "https://..." -O abc.exe

SMB, WebDAV, NFS, FTP/SFTP

```sh
# slow ubuntu mirror
sudo sed -i 's|archive.ubuntu.com|mirror.azvps.vn|g' /etc/apt/sources.list
sudo sed -i 's|security.ubuntu.com|mirror.azvps.vn|g' /etc/apt/sources.list
sed -i.bk 's|archive.ubuntu.com|mirror.azvps.vn|' /etc/apt/sources.list.d/ubuntu.sources # u26
```

### Salary

11/21 31
01/22 31
07/22 51
01/23 51
07/23 81
01/24 02.5
07/24 02.5

f44k 200%, fb-mes window height 484 or below: emoj show down

rsync and rclone

See startup apps: Win+r `shell:startup` Enter

Done:

- k8s cluster on 3 VMs on a Proxmox VE node.
- postgres on VM
- authen/author workflow
- enough fast tasks done.
  Next:
- Clean up some duplicated code portions, put them in reuseable modules.
- Upgrade code base framework version.
- Resource usage monitor, process profiling.
- Load testing.
- Release procedure redefined.
- Support many API versions at the same time, and maybe, many version of clients.
- Statistics:
  - Most called APIs
  - Most used features
  - Data size each client used
- A dashboard.

- Common service, common database.
- Collaboration procedure.
- Estimate efforts needed for a task.

```sh
# faster shutdown, not tested
sudo nano /etc/systemd/system.conf
###
# DefaultTimeoutStopSec=30s
###
sudo systemctl daemon-reload

# port problem
sudo setenforce 0
```

a fun little fact

nmcli shared: can resolve rp3.cat-wall.ts.net, cannot ping

pve lxc u24:

- net.ipv4.ip_forward = 1 by default
- use /etc/apt/sources.list

pve lxc u26

- log problem on root's terminal
- use /etc/apt/sources.list.d/ubuntu.sources
- not use dhcp searchdomain by default

f16 see 171.236.208.97
b450 see 222.253.124.12:41641

https://mcr.microsoft.com/artifact/mar/dotnet/aspnet/tags
mcr.microsoft.com/dotnet/aspnet:6.0-bookworm-slim-amd64

https://mcr.microsoft.com/artifact/mar/dotnet/sdk/tags
mcr.microsoft.com/dotnet/sdk:6.0-bookworm-slim-amd64
