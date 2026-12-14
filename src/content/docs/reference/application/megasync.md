---
title: megasync
---

# megasync

Keywords: mega-sync, mega-cmd.

## Set up sync

```sh
wget https://mega.nz/linux/repo/Fedora_45/x86_64/megacmd-Fedora_45.x86_64.rpm &&
sudo dnf install "$PWD/megacmd-Fedora_45.x86_64.rpm"

read -rp "email: " EMAIL
read -srp "password: " PASS; echo
read -rp "auth code: " CODE
mega-login --auth-code=$CODE $EMAIL $PASS

mkdir -p ~/mega
mega-sync ~/mega /
```

## Add service

```sh
mkdir -p ~/.config/systemd/user
cat > ~/.config/systemd/user/mega-cmd-server.service << EOF
[Unit]
Description=MEGAcmd server (MEGAcmdServer)

[Service]
ExecStart=/usr/bin/mega-cmd-server --do-not-log-to-stdout
ExecStop=/usr/bin/mega-quit

[Install]
WantedBy=default.target
EOF
systemctl --user enable --now mega-cmd-server
# ps aux | grep [m]ega-cmd-server # check

# (Optional) make it start at boot, not just at login
sudo loginctl enable-linger $USER
# loginctl show-user $USER --property=Linger # check
```

## Resolve conflict

```sh
mega-sync
mega-sync-issues
mega-sync-issues --detail kzGFKjqwArU

mega-get /notes/index.md /tmp/index-cloud.md
diff /home/user1/mega/notes/index.md /tmp/index-cloud.md

# option 1: remove cloud, keep local
mega-rm /notes/index.md

# option 2: keep the cloud, backup the local
cp /home/user1/mega/notes/index.md /home/user1/mega/notes/index.md.local-backup
mega-get /notes/index.md /home/user1/mega/notes/index.md --overwrite

mega-sync-issues
mega-sync
```
