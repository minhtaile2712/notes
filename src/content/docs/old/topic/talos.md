---
title: talos
---

# Talos Linux

## Installation

```pwsh
$CpIp='172.23.11.180'
$WkIp='172.23.5.134'

talosctl gen config talos-cluster https://${CpIp}:6443

# (optional) get disks
talosctl get disks -i -n $CpIp
talosctl get disks -i -n $WkIp

talosctl apply-config -i -n $CpIp -f controlplane.yaml
talosctl apply-config -i -n $WkIp -f worker.yaml

# call ONCE on a SINGLE control plane node
talosctl bootstrap -n $CpIp -e $CpIp --talosconfig=./talosconfig
```

## Set up talosctl

```sh
talosctl config endpoint $CpIp --talosconfig=./talosconfig
talosctl config merge ./talosconfig
```

## Others

```sh
talosctl health -n $WkIp
talosctl version -n $WkIp
talosctl dashboard -n $WkIp
```

## Config k8s client

```sh
talosctl kubeconfig alternative-kubeconfig -n $CpIp
# talosctl kubeconfig -n $CpIp
kubectl get nodes
```
