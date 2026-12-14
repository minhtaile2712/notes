---
title: python
---

# Python

## Installation

### Install on Fedora

```sh
sudo dnf install python3-pip
```

### Install on Ubuntu

```sh
sudo apt install -y python-is-python3 python3-venv python3-pip
VENV=venv && python -m venv $VENV && source $VENV/bin/activate
```

## Usages

### Serve html

```sh
python -m http.server
python -m http.server 8000
```

## Others

https://docs.python.org/3/library/string.html
https://docs.python.org/3/library/stdtypes.html#string-methods

```py
import string str = input()
.isalnum() .istitle() .isdigit() .startwith('S') .issupper() .islower()
str.capitalize() ;str
str.center(width) ;str str.center(width[, fillchar])
str.count(sub) ;int str.count(sub[, start[, end]])
str.endswith(suffix) ;bool str.endswith(suffix[, start[, end]])
str.startswith(prefix) ;bool str.startswith(prefix[, start[, end]])
str.expandtabs(tabsize)
str.find(sub[, start[, end]]) str.rfind(sub[, start[, end]])
str.format(*args, **kwargs)
str.index(sub[, start[, end]]) str.rindex(sub[, start[, end]])
str.isalpha()
str.lstrip([chars]) str.rstrip([chars]) str.partition(sep) str.replace(old, new[, count]) str.split(sep=None, maxsplit=-1) str.strip([chars])
```

in / not in : kiem tra (true/false) co thuoc hay khong thuoc mang
