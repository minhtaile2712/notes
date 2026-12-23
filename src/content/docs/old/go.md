---
title: go
---

# go

- accessing a non-existent key in a map returns the zero value of the value type
- `elem, ok := m[key]`: If key is in m, ok is true. If not, ok is false.

- Type assertions: This can give a panic: `t := i.(T)`
- This doesn't: `t, ok := i.(T)`

- ok is false if channel is closed: `v, ok := <-ch`

## Installation

```sh
# wget https://go.dev/dl/go1.24.3.linux-amd64.tar.gz
# curl -O https://go.dev/dl/go1.24.3.linux-amd64.tar.gz
sudo rm -rf /usr/local/go
sudo tar -C /usr/local -xzf go1.24.3.linux-amd64.tar.gz

export PATH=$PATH:/usr/local/go/bin
echo "export PATH=\$PATH:/usr/local/go/bin" >> ~/.zshrc
echo "export PATH=\$PATH:/usr/local/go/bin" >> ~/workspaces/minhtaile.sh

# Check version
go version
```

```
sass --version
hugo version

hugo new site quickstart
cd .\quickstart\
git init
git submodule add https://github.com/theNewDynamic/gohugo-theme-ananke.git themes/ananke
echo "theme = 'ananke'" >> hugo.toml
hugo server --buildDrafts
```
