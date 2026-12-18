---
title: dnf
---

## Fedora package manager

```sh
sudo dnf install name # --assumeno
sudo dnf remove name

dnf list name # list by exact name
dnf info name # see package info
dnf search keyword # do full text search

sudo dnf check-upgrade --refresh # when metadata is outdated
pkcon get-updates # get updates saw in Discover

dnf provides /usr/bin/docker-compose # find what package provides the given binary/file
dnf repoquery -l name | grep /bin # list binaries a package will install (before installing)

# search down
dnf repoquery --requires name # list what this one requires
dnf repoquery --recommends name # list what this one recommends
dnf repoquery --whatsupplements name

# search up
dnf repoquery --whatrequires name # list what requires this one
dnf repoquery --whatrecommends name # list what recommends this one
dnf repoquery --supplements name # list what this one supplements

dnf repoquery --depends name
dnf repoquery --whatdepends name

# --latest-limit=1
```

## Repos

- Repo files moved from `/etc/yum.repos.d/` to `/usr/share/dnf5/repos.d/` from Fedora 45.
- GPG keys moved from `/etc/pki/rpm-gpg/` to `/usr/share/pki/rpm-gpg/`.
- `dnf config-manager addrepo` still adds repo files to `/etc/yum.repos.d/`.
- `fedora-flathub-remote` package provides `flathub` `.conf` file.
- `fedora-workstation-repositories` package provides `google-chrome`, `steam`, `nvidia-driver` repo files.
- `sudo fedora-third-party enable` enables them all.
- `sudo dnf config-manager setopt google-chrome.enabled=1` enable only one.
  `sudo dnf install google-chrome-stable` then can be run.
- `dnf config-manager` writes overrides changes to `/etc/dnf/repos.override.d/99-config_manager.repo`.

```sh
sudo dnf config-manager addrepo --from-repofile https://example.com/test.repo
sudo rm /etc/yum.repos.d/test.repo
dnf repo list # list enabled repos
ls /usr/share/dnf5/repos.d/ /etc/yum.repos.d/ # list repos files
```

## Packages

| Tag         | Strength      | Direction | Auto ins | Purpose              |
| ----------- | ------------- | --------- | -------- | -------------------- |
| Requires    | Hard          | Forward   | Yes      | Removing B removes A |
| Recommends  | Weak (Strong) | Forward   | Yes      | Can remove B later   |
| Supplements | Weak (Strong) | Reverse   | Yes      | Declared by B        |
| Suggests    | Weak (Soft)   | Forward   | No       |                      |
| Enhances    | Weak (Soft)   | Reverse   | No       | Declared by B        |

- qemu-system-x86-core (provides command `qemu-system-x86_64`)
  - qemu-system-x86 (recommended)
    - qemu-kvm < libvirt-daemon-kvm < \* `virt-manager`
    - qemu < libvirt-daemon-qemu < \* `virt-manager`
  - qemu-kvm-core
    - `cockpit-machines`
    - \* systemd-container
      - libvirt-daemon-driver-qemu < `libvirt`
      - libvirt-daemon-driver-lxc < `libvirt`
    - \* incus-agent < \* `incus`
- `libvirt-daemon-common` provides `virt-host-validate`

- Fedora `sudo dnf install @virtualization`, `dnf group info virtualization`
  https://docs.fedoraproject.org/en-US/quick-docs/virtualization-getting-started/
  - libvirt-daemon-config-network
  - libvirt-daemon-kvm
  - qemu-kvm
  - virt-install
  - virt-manager
  - virt-viewer
- Oracle Linux
  https://docs.oracle.com/en/operating-systems/oracle-linux/10/kvm-user/kvm-VirtualizationPackages.html
  - libvirt
  - qemu-kvm
  - qemu-img
  - virt-install
  - virt-viewer
- RHEL
  - qemu-kvm
  - libvirt
  - virt-install
  - virt-viewer

## Change mirror, select exact mirror

```sh
sudo sed -i.bk -e '0,/metalink/s//#metalink/' \
-e '0,\|#baseurl.*|s||baseurl=https://mirror.freedif.org/fedora/fedora/linux/releases/45/Everything/x86_64/os/|' \
/usr/share/dnf5/repos.d/fedora.repo
sudo sed -i.bk -e '0,/metalink/s//#metalink/' \
-e '0,\|#baseurl.*|s||baseurl=https://mirror.freedif.org/fedora/fedora/linux/updates/45/Everything/x86_64/|' \
/usr/share/dnf5/repos.d/fedora-updates.repo
# sudo dnf clean all && sudo dnf makecache # test
```
