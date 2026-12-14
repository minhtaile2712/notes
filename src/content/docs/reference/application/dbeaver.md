---
title: dbeaver
---

# DBeaver

Window > Preferences > Editors > SQL Editor > Code Editor.
At `Auto format`, uncheck `Convert keyword case`

Window > Preferences > User Interface > Miscellaneous.
At `Holiday decorations`, uncheck `Show holiday decorations`.

## Install on Ubuntu

```sh
wget -qO- https://dbeaver.io/debs/dbeaver.gpg.key |
sudo tee /etc/apt/keyrings/dbeaver.asc
echo "deb [signed-by=/etc/apt/keyrings/dbeaver.asc] https://dbeaver.io/debs/dbeaver-ce /" |
sudo tee /etc/apt/sources.list.d/dbeaver.list
sudo apt update && sudo apt install dbeaver-ce
```
