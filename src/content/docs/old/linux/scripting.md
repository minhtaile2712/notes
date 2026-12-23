---
title: scripting
---

# Scripting

```sh
case "$SERVER" in *:*) HOST=${SERVER%%:*}; PORT=${SERVER##*:} ;; *) HOST=$SERVER; PORT=4090 ;; esac
ar -x ${LINK##*/} && tar -xf data.tar.xz
... | xargs -r curl -fsSLO
tar -xf "${URL##*/}"
```
