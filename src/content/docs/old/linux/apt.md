---
title: apt
---

# apt Package Manager

Keywords: linux apt, linux repository, linux package, linux source,
keyring, OpenPGP certificate, .pgp, ASCII-Armored, .asc.

## Repository

- Repositoies are defined in
  - `/etc/apt/sources.list` file.
  - `.list`, `.sources` files placed in `/etc/apt/sources.list.d/` directory.
- In a `.list` file, each line defines a repository.

## Certificate

- Repositories MUST be signed with an OpenPGP certificate.
- OpenPGP certificates SHOULD be signed by other keys.
- Certificate location:
  - `/usr/share/keyrings/`: used if future updates will be managed by a package (usually named `deriv-archive-keyring`)
  - `/etc/apt/keyrings/`: used if future updates will be managed locally (not exist by default)
- `/etc/apt/trusted.gpg.d/` and `apt-key add` is deprecated, `/usr/share/keyrings/` is current best practices.
- .gpg may require `| gpg --dearmor |`.
- .asc is text, should be put in `/etc/apt/keyrings/`.
- .gpg is binary, should be put in `/usr/share/keyrings/`.

## Package file

```sh
dpkg-deb -I docker-desktop-amd64.deb # Show info of a package
dpkg-deb -c docker-desktop-amd64.deb # Show list of files in a package
dpkg-deb -x docker-desktop-amd64.deb output/files/ # Extract files in a package
dpkg-deb -e docker-desktop-amd64.deb output/scripts/ # Extract scripts in a package
```
