---
title: services
---

# linux services

Keywords: systemd, systemctl, journalctl

- On a `systemd` system, service files are located in `/usr/lib/systemd/system/`.
  Check by `systemctl show -p FragmentPath <service-name>`
- `systemctl enable` creates symlinks of these in `/etc/systemd/system/*.wants/` for autostart.
  `*.wants/` can be `multi-user.target.wants/`, `graphical.target.wants/`, `network-online.target.wants/`, `default.target.wants/`.
  We can check by running `systemctl cat <service-name> | sed -n '/\[Install\]/,$p'`.

```sh
sudo systemctl start servicename
sudo systemctl stop servicename
sudo systemctl restart servicename
sudo systemctl reload servicename
sudo systemctl reload-or-restart servicename

# auto startup
sudo systemctl enable servicename
sudo systemctl enable --now servicename
sudo systemctl disable servicename

# check
sudo systemctl status servicename
systemctl is-active application.service
systemctl is-enabled application.service
systemctl is-failed application.service

# prevent a service from being started, automatically or manually
sudo systemctl mask nginx.service
# sudo systemctl unmask nginx.service

# view logs
sudo journalctl -u servicename -f # follow, USE THIS!!!
sudo journalctl -u servicename -e # read from end
sudo journalctl -u servicename # read from start

# view service file
ls /etc/systemd/system
cat /etc/systemd/system/service-name.service
```
