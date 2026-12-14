---
title: agents
---

# Agents

- Pipelines:
  https://tfs.tmtco.dev/MainCollection/SuperApp/_build
- tpos_2024_agent:
  https://tfs.tmtco.dev/MainCollection/SuperApp/_settings/agentqueues?queueId=172&view=agents
- wionpos_v2:
  https://tfs.tmtco.dev/MainCollection/SuperApp/_settings/agentqueues?queueId=359&view=agents

Set up agents on Ubuntu 24.04.

## Prepare environment

On Fedora, do [setup](/assessed/podman.md#setup-on-fedora), then:

```sh
sudo dnf install -y kubernetes1.37-client helm
```

On Ubuntu:

- Add non-root [user](/linux/tasks#add-user).
- Install git: `sudo apt update && sudo apt install -y git` for PVE CT Ubuntu 24.04.
- Install [docker](/docker/docker-engine#install-on-ubuntu).
- Install [kubectl](/kubernetes/kubectl#install-on-ubuntu).
- Install [helm](/kubernetes/helm#install-on-ubuntu).
- `sudo apt install libicu78` for LXC Ubuntu 26.04.

## Set up agent

Login as non-root user. Download agent file:

```sh
AGENT_ROOT=~/ap-agents
mkdir -p $AGENT_ROOT && cd $AGENT_ROOT
wget https://tfs.tmtco.dev/_apis/public/distributedtask/downloads/agents/vsts-agent-linux-x64-3.238.0.tar.gz
```

Create and run agent (repeatable):

```sh
AGENT_NAME=tmt_f45_agent_3 # CHANGE ME
AGENT_POOL=tpos_2024_agent # tpos_2024_agent for dev, wionpos_v2 for production
AGENT_TOKEN=
AGENT_URL=https://tfs.tmtco.dev/MainCollection

# extract agent file
mkdir -p $AGENT_ROOT/$AGENT_NAME && cd $AGENT_ROOT/$AGENT_NAME
tar -xf $AGENT_ROOT/vsts-agent-linux-x64-3.238.0.tar.gz

# configure agent
./config.sh --unattended --url $AGENT_URL --auth pat --token $AGENT_TOKEN \
--pool $AGENT_POOL --agent $AGENT_NAME --replace --acceptTeeEula

# install and start agent as a service
sudo ./svc.sh install $USER
sudo ./svc.sh start
```

Troubleshoot:

```sh
ls /etc/systemd/system/vsts.agent.tfs.* # list agent service file
sudo ./svc.sh status # view agent status

# remove a agent
sudo ./svc.sh stop
sudo ./svc.sh uninstall
```

## Install Kerio VPN

- Inside container:
  - Proxmox VE CT: Resources > Add > Device Passthrough: `/dev/net/tun`.
  - LXC CT: see [this](/linux/lxc#passthrough-devnettun-device).

For Ubuntu:

```sh
command -v curl >/dev/null && GET='curl -fsSL' || GET='wget -qO-'
FILE=kerio-control-vpnclient-9.6.1-9306-p1-linux-amd64.deb
$GET https://cdn.kerio.com/dwn/control/control-9.6.1-9306/$FILE > $FILE
sudo apt update && sudo apt install -y ./$FILE
# vpn.projects.tmtco.org|tailm|<password>
sudo mkdir -p /etc/systemd/system/kerio-kvc.service.d
echo -e "[Install]\nAlias=" | sudo tee /etc/systemd/system/kerio-kvc.service.d/override.conf >/dev/null
sudo systemctl enable kerio-kvc
$GET https://rke.t-idc.net # test
```

For Fedora:

```sh
#!/usr/bin/env bash
set -euo pipefail

sudo dnf install -y libxcrypt-compat

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"; unset PASSWORD XOR' EXIT
cd "$WORK"

read -rp "server: [vpn.projects.tmtco.org] " SERVER
SERVER="${SERVER:-vpn.projects.tmtco.org}"
read -rp "username: " USERNAME; read -srp "password: " PASSWORD; echo
XOR=$(printf '%s' "$PASSWORD" | od -An -v -tu1 | awk '{for(i=1;i<=NF;i++) printf "%02x", xor($i,85)}')
case "$SERVER" in *:*) HOST=${SERVER%%:*}; PORT=${SERVER##*:} ;; *) HOST=$SERVER; PORT=4090 ;; esac

FP=$(echo | openssl s_client -connect "${HOST}:${PORT}" 2>/dev/null |
openssl x509 -fingerprint -md5 -noout | sed 's/.*=//') || true
[ -n "$FP" ] || { echo "could not fetch fingerprint" >&2; exit 1; }

sudo install -m 0600 /dev/null /etc/kerio-kvc.conf
sudo tee /etc/kerio-kvc.conf >/dev/null <<EOF
<config>
  <connections>
    <connection type="persistent">
      <server>${HOST}</server>
      <port>${PORT}</port>
      <username>${USERNAME}</username>
      <password>XOR:${XOR}</password>
      <fingerprint>${FP}</fingerprint>
      <active>1</active>
    </connection>
  </connections>
</config>
EOF

LINK=https://cdn.kerio.com/dwn/control/control-10.0.1-9439/kerio-control-vpnclient-10.0.1-9439-linux-amd64.deb
curl -fLO $LINK
ar -x ${LINK##*/} && tar -xf data.tar.xz
sudo install -m 0755 usr/lib/*.so* /usr/lib64/ && sudo ldconfig
sudo install -m 0755 usr/sbin/kvpncsvc /usr/sbin/kvpncsvc

sudo mkdir -p /var/log/kerio-kvc
LIBDIR=/var/lib/kerio-control-vpn
sudo mkdir -p $LIBDIR
sudo ln -sfn /var/log/kerio-kvc $LIBDIR/logs

sudo cp lib/systemd/system/kerio-kvc.service /etc/systemd/system/kerio-kvc.service
sudo mkdir -p /etc/systemd/system/kerio-kvc.service.d
echo -e "[Install]\nAlias=\n[Service]\nExecStart=\nExecStart=/usr/sbin/kvpncsvc $LIBDIR" |
sudo tee /etc/systemd/system/kerio-kvc.service.d/override.conf >/dev/null
sudo systemctl daemon-reload
sudo systemctl enable kerio-kvc
sudo systemctl restart kerio-kvc
```
