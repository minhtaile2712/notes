---
title: Pipelines Agent
---

Agent pools:

- [tpos_2024_agent](https://tfs.tmtco.dev/MainCollection/SuperApp/_settings/agentqueues?queueId=172&view=agents)
- [wionpos_v2](https://tfs.tmtco.dev/MainCollection/SuperApp/_settings/agentqueues?queueId=359&view=agents)

## Prepare environment

On Fedora, do [setup](/assessed/podman.md#setup-on-fedora), then:

```sh
sudo dnf install -y kubernetes1.37-client helm yq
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
AGENT_NAME=tmt_f45_agent_1 # CHANGE ME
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
