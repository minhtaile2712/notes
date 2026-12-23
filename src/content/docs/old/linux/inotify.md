---
title: inotify
---

# inotify

The configured user limit (128) on the number of inotify instances has been reached, or the per-process limit on the number of open file descriptors has been reached

- `fs.inotify.max_user_instances`: the maximum number of inotify instances (i.e., watchers) that a single user can create. Default: 128.
- `fs.inotify.max_user_watches`: the total number of watches (i.e., files/directories being watched) that a single user can set across all inotify instances. Default: 8192.

```sh
# View current
sysctl fs.inotify.max_user_instances
sysctl fs.inotify.max_user_watches

# Increase it
echo 'fs.inotify.max_user_instances=1024' | sudo tee -a /etc/sysctl.d/99-inotify.conf
echo 'fs.inotify.max_user_watches=524288' | sudo tee -a /etc/sysctl.d/99-inotify.conf
sudo sysctl -p /etc/sysctl.d/99-inotify.conf
```
