---
title: checksum
---

# checksum

Keywords: get hash, get file hash, sha256sum, sha512sum.

## Ubuntu

https://ubuntu.com/tutorials/how-to-verify-ubuntu

```sh
wget https://releases.ubuntu.com/resolute/SHA256SUMS

# optional
wget https://releases.ubuntu.com/resolute/SHA256SUMS.gpg
gpg --keyid-format long --verify SHA256SUMS.gpg SHA256SUMS
# gpg --keyid-format long --keyserver hkp://keyserver.ubuntu.com --recv-keys 0xD94AA3F0EFE21092

sha256sum -c SHA256SUMS 2>&1 | grep OK
```
