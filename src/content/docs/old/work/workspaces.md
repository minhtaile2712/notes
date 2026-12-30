---
title: workspaces
---

# work workspaces

Login as non-root user or [add one](/linux/tasks#add-user).

Add SSH key [here](/topic/ssh#add-public-key)

```sh
# Setup aliases:
cat > ~/.bash_aliases << EOF
# alias gfh='sha256sum'
# alias ce='code'
# alias fe='xdg-open'
alias ct='clear'
alias rf='rm -rf'

alias dr='dotnet run'
alias drs='dotnet run -lp https'
alias db='dotnet build'
alias dw='dotnet watch'
EOF

# Add essential packages
which wget curl git tmux
sudo apt update && sudo apt install -y curl git tmux
```

Setup [Git](../application/git#initial-setup).

Setup [Docker on Ubuntu](/docker/docker-engine#install-on-ubuntu).
Or [Podman on Fedora](/assessed/podman.md#setup-on-fedora).

Setup [dotnet](/dotnet/install#dotnet-install).

- Clone source:

```sh
BASE=~/workspaces/tmt/wionpos # CHANGE ME
mkdir -p $BASE && cd $BASE
git clone https://tfs.tmtco.dev/MainCollection/SuperApp/_git/super_app .
git switch -c wionposv3/dev origin/wionposv3/dev

git sparse-checkout set --no-cone '/*' \
'!/.agents/' \
'!/.claude/' \
'!/azure-pipelines/' \
'!/build/' \
'!/charts/' \
'!/docs/' \
'!/documents/' \
'!/front_end/' \
'!/src/building-blocks/' \
'!/src/front_end/' \
'!/src/frameworks/HotChocolate.Data.MongoDb/' \
'!/src/frameworks/HotChocolate.Types.MongoDb/' \
'!/src/modules/basic-theme/' \
'!/src/modules/blob-storing-database/' \
'!/src/modules/blogging/' \
'!/src/modules/client-simulation/' \
'!/src/modules/cms-kit/' \
'!/src/modules/docs/' \
'!/src/modules/openiddict/' \
'!/src/modules/virtual-file-explorer/' \
'!/src/modules/Volo.BasicTheme/' \
'!/src/services/delivery-otp/' \
'!/src/services/health-check/' \
'!/src/services/hrm/' \
'!/src/services/liveapp/' \
'!/src/services/notification/' \
'!/src/services/order-management/' \
'!/src/services/search-engine/' \
'!/src/services/socket-liveapp/' \
'!/src/services/socket-notification/' \
'!/src/services/socket-tdeskapp/' \
'!/src/services/socket-tpos/' \
'!/src/services/tcheck/' \
'!/src/services/tdesk/' \
'!/src/services/tdesk-web/' \
'!/src/services/tictic/' \
'!/src/services/tshop/' \
'!/service-packages/' \
'!/src/sync-data-wipix/' \
'!/templates/'
# git sparse-checkout disable
```

- Create tmux session file:

```sh
nano ~/workspaces/tmt/tmux.sh
### paste this
#!/usr/bin/env bash

NAME=wionpos # CHANGE ME
BASE=$HOME/workspaces/tmt/$NAME

attach() {
    [ -n "$TMUX" ] && exec tmux switch-client -t "=$NAME"
    exec tmux attach-session -t "=$NAME"
}

tmux has-session -t "=$NAME" 2>/dev/null && attach
tmux new-session -d -s "$NAME" -c "$BASE" || exit 1

tmux new-window -t $NAME:1 -n gatew-authe
tmux send-keys -t $NAME:1 \
"cd $BASE/src/api-gateways/TMT.Gateways.Mobile; clear" Enter
tmux split-window -v -t $NAME:1
tmux send-keys -t $NAME:1 \
"cd $BASE/src/services/tpos-authentication/src/TPos.Authentication.HttpApi.Host; clear" Enter

tmux new-window -t $NAME:2 -n setti-custo
tmux send-keys -t $NAME:2 \
"cd $BASE/src/services/setting-management/src/WiOnPos.SettingManagement.HttpApi.Host; clear" Enter
tmux split-window -v -t $NAME:2
tmux send-keys -t $NAME:2 \
"cd $BASE/src/services/customer-management/src/TMT.CustomerManagement.HttpApi.Host; clear" Enter

tmux new-window -t $NAME:3 -n inven-cashb
tmux send-keys -t $NAME:3 \
"cd $BASE/src/services/inventory-management/src/TPos.InventoryManagement.HttpApi.Host; clear" Enter
tmux split-window -v -t $NAME:3
tmux send-keys -t $NAME:3 \
"cd $BASE/src/services/cashbook/src/TPos.CashbookManagement.HttpApi.Host; clear" Enter

tmux new-window -t $NAME:4 -n order-produ
tmux send-keys -t $NAME:4 \
"cd $BASE/src/services/ordering/src/TPos.Ordering.HttpApi.Host; clear" Enter
tmux split-window -v -t $NAME:4
tmux send-keys -t $NAME:4 \
"cd $BASE/src/services/product-management/src/TPos.ProductManagement.HttpApi.Host; clear" Enter

tmux new-window -t $NAME:5 -n publi-file
tmux send-keys -t $NAME:5 \
"cd $BASE/src/services/publiEnteranagement/src/WiOnPos.PublicManagement.HttpApi.Host; clear" Enter
tmux split-window -v -t $NAME:5
tmux send-keys -t $NAME:5 \
"cd $BASE/src/services/file-management/src/WiOnPos.FileManagement.HttpApi.Host; clear" Enter

tmux new-window -t $NAME:6 -n bash-bill
tmux send-keys -t $NAME:6 \
"cd $BASE/src; clear" Enter
tmux split-window -v -t $NAME:6
tmux send-keys -t $NAME:6 \
"cd $BASE/src/services/billing-management/src/WiOnPos.BillingManagement.HttpApi.Host; clear" Enter

tmux select-window -t $NAME:0

attach
###
chmod +x ~/workspaces/tmt/tmux.sh
```

- Add swap, see [this](../linux/swap)

## Use VPN inside LXC container

Create a container using Proxmox VE, or using LXC on Fedora:

- Create a [bridge](/linux/nmcli#create-bridge-with-an-interface).
- Create a [LXC](/linux/lxc#create-a-lxc-on-fedora-using-existing-bridge).
- Make sure `/dev/net/tun` is passed-through.
  For LXC, see [passthrough](/linux/lxc#devnettun-passthrough).

Configure the container by doing these inside:

- Install [VPN](/work/agents#install-kerio-vpn).
- Enable [IP forwarding](/linux/networking#ip-forwarding).
- Add [IP masquerading](/linux/networking#ip-masquerading).

On Linux clients, [add routes](/linux/networking#add-route) for VPN subnets.
Or on Windows (admin):

```sh
route -p add 192.168.98.240 mask 255.255.255.240 $VPN_HOST # -p : permanent
route delete 192.168.98.240 mask 255.255.255.240 # undo
route print -4 # check
```

Test: `wget -qO- https://rke.t-idc.net`

## Run compose

```sh
FILE=~/workspaces/tmt/compose-up.sh
echo > $FILE \
docker compose -f ~/workspaces/tmt/wionpos/build/Dev/docker/docker-compose.infrastructure.yml up -d
chmod +x $FILE

FILE=~/workspaces/tmt/compose-down.sh
echo > $FILE \
docker compose -f ~/workspaces/tmt/wionpos/build/Dev/docker/docker-compose.infrastructure.yml down
echo >> $FILE docker volume rm wionpos_kafka-data wionpos_postgres-data wionpos_redis-data wionpos_seq-data
chmod +x $FILE
```
