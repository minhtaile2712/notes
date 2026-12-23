---
title: fact
---

# fact

- root's shell: `/bin/bash`.
- shell of user created without `-s`: `/bin/sh`.
- `/bin/sh` -> `/bin/bash`, `/usr/bin/sh` -> `/usr/bin/bash`, `/bin/` -> `/usr/bin/` (checked on Fedora).

- Directory permissions: Read (r), Write (w), and Execute (x).
- Execute (x) permission is known as Search Permission.
- `cd` (enter, traverse, search) requires Execute (x) permission.
- `ls` (list names) requires Read (r) permission.

- Memory: used = total - (free + buff_cache - shared)
- Memory: available = free + buff_cache - share
- Memory: used + available = total
