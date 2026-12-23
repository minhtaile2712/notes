---
title: tasks
---

# Linux Tasks

## Calculate

- `[[ ... ]]` (Conditional Expression)
  - Best for: Strings, file tests, and regular expressions.
  - Operators: `-eq`, `-ne`, `-lt`, `-gt`, `=`, `=~`.

- `(( ... ))` (Arithmetic Evaluation)
  - Best for: Pure math and integer comparisons.
  - Operators: `>`, `>=`, `<`, `<=`, `==`, `!=`, `+`, `-`, `*`, `/`.

- `echo "sqrt(16)" | bc`, `echo $(( 2**3))`.

## Check and install

`command -v nano >/dev/null || sudo apt install -y nano`

## See exit status

Exit status of the immediately preceding command
is stored in the special shell variable `$?`: `echo $?`.

## Compare strings

```sh
STR1=
STR2=
[[ "$STR1" == "$STR2" ]] && echo "Equal"
```

## login session

```sh

id # Show ID of current user

# Check current logged in session
w
who # list users and their tty
loginctl list-sessions
loginctl show-session 1
loginctl session-status

loginctl unlock-session 1
loginctl lock-session 1


sudo chvt 13 # change display to tty
sudo fgconsole # check currently displaying tty
```

```sh
# skip ssl validating
wget --no-check-certificate https://...

# compress
# tar and zip always save the path.
tar -czf VTOYEFI.tar.gz /run/media/user1/VTOYEFI
zip -r VTOYEFI.zip /run/media/user1/VTOYEFI
# If that's not desired, change dir:
tar -czf VTOYEFI.tar.gz -C /run/media/user1 VTOYEFI # single top folder
tar -czf VTOYEFI.tar.gz -C /run/media/user1/VTOYEFI .
(cd /run/media/user1 && zip -r ~/Downloads/VTOYEFI.zip VTOYEFI) # single top folder
(cd /run/media/user1/VTOYEFI && zip -r ~/Downloads/VTOYEFI.zip .)

# check without extracting
tar -tf VTOYEFI.tar.gz 2>/dev/null # -v # permissions, sizes, dates
unzip -l VTOYEFI.zip

# extract
unzip VTOYEFI.zip # extract to current dir (extract here)
unzip VTOYEFI.zip -d my-dir # create dir if not existed
tar -xf VTOYEFI.tar.gz # extract to current dir (extract here)
mkdir -p my-dir && tar -xf VTOYEFI.tar.gz -C my-dir # extract to existed folder

# Prints all environment variables
printenv

# Get file info
stat filename

# View which service is listening on which port
sudo ss -tulpn sport 53
# sudo tcpdump -ni eth0 udp port 53 # debug
# sudo tcpdump -i lxcbr0 port 67 or port 68 -n

# Not writing command history
unset HISTFILE

# Check current init system
cat /proc/1/comm

# See uptime
uptime -p | tail -c+4

# See release info
cat /etc/os-release | grep 'PRETTY_NAME' | cut -d "\"" -f2

# change hostname, set hostname
hostnamectl set-hostname new_hostname
```

## View SMART data

- CLI: `smartmontools`. GUI: `gsmartcontrol`.
- `sudo smartctl -a /dev/nvme0n1`.
  With NVMe SSDs, Data Units Written 122,465,919 is 122465919\*1000\*512 bytes.
- `sudo smartctl -a /dev/sda`.
  With SATA SSDs, Total_LBAs_Written 64188927165 is 64188927165\*512 bytes.

## Fix dual boot time

```sh
# display time, time zone, whether RTC is local or UTC
timedatectl

# treat RTC as UTC
sudo timedatectl set-local-rtc 0

# update time
sudo systemctl restart systemd-timesyncd
sudo hwclock --systohc

# change time zone
sudo timedatectl set-timezone Asia/Ho_Chi_Minh
sudo systemctl restart systemd-timesyncd
```

## Test internet speed

Keywords: speedtest, speed test

```sh
curl -fsSL https://packagecloud.io/ookla/speedtest-cli/gpgkey | \
sudo tee /etc/apt/keyrings/ookla_speedtest-cli-archive-keyring.asc >/dev/null

# Source: https://packagecloud.io/install/repositories/ookla/speedtest-cli/config_file.list?os=debian&dist=trixie
echo 'deb [signed-by=/etc/apt/keyrings/ookla_speedtest-cli-archive-keyring.asc] https://packagecloud.io/ookla/speedtest-cli/debian/ trixie main' |
sudo tee -a /etc/apt/sources.list.d/ookla_speedtest-cli.list >/dev/null
echo 'deb-src [signed-by=/etc/apt/keyrings/ookla_speedtest-cli-archive-keyring.asc] https://packagecloud.io/ookla/speedtest-cli/debian/ trixie main' |
sudo tee -a /etc/apt/sources.list.d/ookla_speedtest-cli.list >/dev/null

sudo apt install speedtest

speedtest
```

Using iperf3

```sh
# sudo apt install iperf3

iperf3 -c remote-host
iperf3 -c remote-host -R # server sends data
iperf3 -c remote-host -u # udp test, -b 100M

iperf3 -s # server, daemon mode: -D
```

## Check connection speed

```sh
cat /sys/class/net/eth0/speed
```

## List binaries in a package on Ubuntu/Debian

```sh
dpkg -L package-name | grep /bin # list binaries a package installed
apt-file list package-name | grep /bin # list binaries a package will install
```

## Get info

Extracted from multipass: src/daemon/runtime_instance_info_helper.cpp

```sh
# Memory usage
free -b | grep 'Mem:' | awk '{printf $3}'
# Memory total
free -b | grep 'Mem:' | awk '{printf $2}'

# Disk usage
df -t ext4 -t vfat --total -B1 --output=used | tail -n 1
# Disk total
df -t ext4 -t vfat --total -B1 --output=size | tail -n 1
```

## extract file, unzip file

```sh
sudo apt install unzip

mkdir extracted
unzip file.zip -d extracted
```

## check version, see version, linux version, kernel version

```sh
cat /etc/os-release
uname -a
hostnamectl
```

## download files

```sh
# different name (recommended)
curl -o newfilename.zip https://example.com/file.zip
wget -O newfilename.zip https://example.com/file.zip

# same name
curl -O https://example.com/file.zip
wget https://example.com/file.zip

scp user@host:~/workspaces/file1 ./
```

## upload files

```sh
scp ./image.iso root@pve-ip:/var/lib/vz/template/iso/
rsync -avh /file root@pve-ip:/var/lib/vz/template/iso/
```

## linux users

### Add user

```sh
# on Ubuntu
USER_NEW=user1
sudo useradd -m -s /bin/bash $USER_NEW
echo "$USER_NEW:ffff" | sudo chpasswd
sudo usermod -aG sudo $USER_NEW

# on Fedora
USER_NEW=user1
sudo useradd -m -s /bin/bash $USER_NEW
echo "$USER_NEW:ffff" | sudo chpasswd
sudo usermod -aG wheel $USER_NEW
```

```sh
# list users, get users, see users
cat /etc/passwd

# get user info
id $USER_NEW

# delete user
userdel -r $USER_NEW

# see current user
who
```

## Pretent other user

```sh
sudo -u user1 -i
sudo -u <username> <command> # run a command as other user

# start a new login shell as user
su - user1
sudo su - # as root

# switch to user, but keep current directory, environment variables
su user1
sudo su # to root
```

## linux groups

```sh
# list groups
cat /etc/group

# see groups a user belongs to
groups $USER

# see groups current user belongs to
groups

# List users in a group
getent group groupname

# remove user from group
sudo gpasswd -d $USER incus-admin

# simply logging out does not take affect, from other console (e.g. ssh) run this
systemctl stop user@$(id -u user1).service # or
# loginctl terminate-user user1 # this works but also kicks this login session
ps -u user1 # check running processes by user
```
