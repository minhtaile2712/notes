---
title: path
---

# Linux PATH

- See PATH, print PATH: `echo $PATH | tr ':' '\n'`
- `/opt` contains contained, megacmd, megasync, google.
- `/usr/share/` contains code, many others.

Shell types:

- login interactive shell (SSH)
- login non-interactive shell (rare)
- non-login interactive shell (GNOME terminal)
- non-login non-interactive shell (cron job running a bash script)

## How PATH works on Debian 13

- Login shell sources `/etc/profile`:
  - `/etc/profile` sets the initial `$PATH`.
    - root: `/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin`.
    - user: `/usr/local/bin:/usr/bin:/bin:/usr/local/games:/usr/games`.
  - `/etc/profile` sources `/etc/bash.bashrc` if interactive bash.
  - `/etc/profile` sources files in `/etc/profile.d/*.sh`.
- Login shell then sources `~/.profile`.
  - `~/.profile` sources `~/.bashrc`.
    - `~/.bashrc` sources `~/.bash_aliases` if it exists.
  - `~/.profile` adds `~/bin` to `$PATH` if it exists.
  - `~/.profile` adds `~/.local/bin` to `$PATH` if it exists.
- `/bin` points to `/usr/bin`. `/sbin` points to `/usr/sbin`.

## How PATH works on Fedora 43 KDE

- Login shell sources `/etc/profile`:
  - `/etc/profile` sets PATH:
    - root: `/usr/local/sbin:/usr/sbin:$PATH`.
    - user: `$PATH:/usr/local/sbin:/usr/sbin`.
  - `/etc/profile` sources files in `/etc/profile.d/*.sh`, sources `/etc/profile.d/sh.local`.
  - `/etc/profile` sources `/etc/bashrc` if interactive bash.
    - `/etc/bashrc` sources files in `/etc/profile.d/*.sh`.
- Login shell then sources `~/.bash_profile`.
  - `~/.bash_profile` sources `~/.bashrc` if exists.
    - `~/.bashrc` sources `/etc/bashrc` if exists.
      - `/etc/bashrc` sources files in `/etc/profile.d/*.sh`.
    - `~/.bashrc` adds `$HOME/.local/bin:$HOME/bin` to beginning of PATH.
    - `~/.bashrc` sources files in `~/.bashrc.d` if this dir exists.

- Interactive non-login shell sources `~/.bashrc`.

`# Bash login shells run only /etc/profile # Bash non-login shells run only /etc/bashrc`

## Where to add binaries

### Single binary, single executable

For user-only (RECOMMENDED), put it in `~/.local/bin`.

```sh
mkdir -p ~/.local/bin

URL=$(curl -s https://api.github.com/repos/microsoft/edit/releases/latest |
jq -r '.assets[] | select(.name | endswith("x86_64-linux-gnu.tar.gz")) | .browser_download_url')
curl -fsSL "$URL" | tar -xz
mv ./edit ~/.local/bin # sudo apt install libicu-dev
```

For system-wide, put it in `/usr/local/bin/`.

```sh
wget -O yq https://github.com/mikefarah/yq/releases/latest/download/yq_linux_amd64
chmod +x yq
sudo mv yq /usr/local/bin/
```

### App folder

For user-only, put it in `~/opt` then link it to `~/.local/bin`.

```sh
mkdir -p ~/.local/bin ~/opt

mv android-studio ~/opt
ln -s ~/opt/android-studio/bin/studio ~/.local/bin/studio
```

For system-wide, put it in `/opt/` then link it to `/usr/local/bin/`.

```sh
sudo mv android-studio /opt
sudo ln -s /opt/android-studio/bin/studio /usr/local/bin/studio
```
