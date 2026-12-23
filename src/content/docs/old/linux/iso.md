---
title: iso
---

# iso

Create iso file

```sh
# recommended way
sudo apt install xorriso
xorrisofs -JRV "cidata" -o cidata.iso cidata/

# legacy, do not use
sudo apt install genisoimage
genisoimage -JRV "cidata" -o cidata.iso cidata/
```
