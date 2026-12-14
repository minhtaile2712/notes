---
title: ssh
---

# ssh

- Break out of hanging session: `Enter ~ .`

## Tasks

### Install SSH server

```sh
sudo apt install openssh-server
systemctl status ssh
```

### Generating SSH key pair

```sh
ssh-keygen -t ed25519 -C "minhtaile2712@gmail.com" # Tested on Windows and Ubuntu
```

### Add public key

Add public key to Linux host

```sh
mkdir -p ~/.ssh && chmod 700 ~/.ssh
echo "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFUnYqSkRCdexg6iJGr27nf74g9TKHCyJn5Rmk8dWwPr" >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
```

### Add private key to Linux host

```sh
# mkdir -p ~/.ssh && chmod 700 ~/.ssh
install -m 600 /dev/null ~/.ssh/id_ed25519
nano ~/.ssh/id_ed25519 # paste the private key in
```

### Update password-based login

```sh
sudo nano /etc/ssh/sshd_config
# PermitRootLogin yes # enable password-based login for root
# PermitRootLogin prohibit-password # disable password-based login for root
# PasswordAuthentication no # disable password-based login for all users
sudo systemctl restart sshd

sshd -T | grep -E 'passwordauthentication|kbdinteractiveauthentication|permitrootlogin'
# ViettelIDC viettelidc
cat /etc/ssh/sshd_config.d/50-cloud-init.conf # PasswordAuthentication yes
echo 'PasswordAuthentication no' >> /etc/ssh/sshd_config.d/99-disable-password.conf
```

### Download from SSH host

`scp username@remoteHost:/remote/dir/file.txt /local/dir/`

### Upload to SSH host

`scp -r ./build/* admin@95.111.202.121:/home/admin/deploy/website`

### Show fingerprint of specified key file

Output including size in bit (e.g. 2048, 256 for ED25519), SHA256, type (e.g. RSA, ED25519)

```sh
ssh-keygen -l -f <key_file>
```

## SSH Port Forwarding, SSH Tunneling

- `-N`: No command execution: Don't run a shell or any command on the remote host — just set up the tunnel
- `-T`: Disable pseudo-tty allocation: Don't allocate a terminal session (no interactive prompt)

```sh
# Local port forwarding

# Listen on port 3000 on your local machine and
# forward any connections made here through
# the SSH connection to remote-host,
# and from there, connect to any-host:any-port.
ssh -NT -L localhost:3000:any-host:any-port remote-host
ssh -NT -L 3000:any-host:any-port remote-host # all interfaces

# Remote port forwarding

# Listen on port 3000 on remote-host and
# forward any connections made there through
# the SSH connection to your local machine,
# and from here, connect to any-host:any-port
ssh -NT -R localhost:3000:any-host:any-port remote-host
ssh -NT -R 3000:any-host:any-port remote-host # all interfaces
```

### Other info

- Amazon EC2 supports ED25519 and 2048-bit SSH-2 RSA keys for Linux instances.
- Amazon EC2 only supports 2048-bit SSH-2 RSA keys for Windows instances.
- Amazon can create 2048-bit SSH-2 RSA or 256-bit ED25519 key.
- Amazon private key file format .pem will have .cer extension.
- Amazon private key file format .ppk will have .ppk extension.
- Private key permissions should be change to 400 to prevent the error
  `WARNING: UNPROTECTED PRIVATE KEY FILE!` by running:
  `chmod 400 <key_file>`

## SSH on Windows

```ps1
# Install OpenSSH Server
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
# Command below requires Admin Windows PowerShell
# Get-WindowsCapability -Online | Where-Object Name -like 'OpenSSH.Server*'

# Start it
Start-Service sshd
# ls C:\ProgramData\ssh\
Set-Service sshd -StartupType Automatic
# Get-CimInstance Win32_Service -Filter "Name='sshd'"

# Enable access without Tailscale
Get-NetConnectionProfile
Set-NetConnectionProfile -InterfaceAlias "vEthernet (External Switch)" -NetworkCategory Private # require Admin
# OR
Windows Defender Firewall with Advanced Security > Inbound Rules
OpenSSH SSH Server (sshd) > Properties > Advanced > check Public

# Use public key
C:\ProgramData\ssh\administrators_authorized_keys

# Other
Get-Service *ssh*
Get-Service sshd
Get-Service | Where-Object Name -eq sshd
```
