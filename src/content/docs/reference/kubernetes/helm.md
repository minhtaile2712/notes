---
title: helm
---

# Helm

https://helm.sh/docs/intro/cheatsheet/

## Installation

### Install on Fedora

`sudo dnf install helm`

### Install on Ubuntu

```sh
wget -qO- https://packages.buildkite.com/helm-linux/helm-debian/gpgkey |
sudo tee /etc/apt/keyrings/helm.asc >/dev/null
echo "deb [signed-by=/etc/apt/keyrings/helm.asc] https://packages.buildkite.com/helm-linux/helm-debian/any/ any main" |
sudo tee /etc/apt/sources.list.d/helm-stable-debian.list >/dev/null
sudo apt update && sudo apt install helm
```

## Usages

```sh
# show the contents of the values.yaml file
helm show values ./my-chart
helm show values ./my-chart-0.1.1.tgz

# retrieves the current values of a specific release that has been deployed
helm get values my-chart --namespace tmt

helm get values package --namespace tmt
helm upgrade package --values .\values.yaml . -n tmt

# Working with repo:
helm repo add bitnami https://charts.bitnami.com/bitnami
helm search repo bitnami
helm search hub abc
helm repo update
helm repo list
helm repo remove repo-name

helm install bitnami/mysql --generate-name
helm show chart bitnami/mysql
helm list | helm ls
helm install your-release-name bitnami/wordpress
helm install -f values.yaml bitnami/wordpress --generate-name # --values or -f
helm status your-release-name
helm show values bitnami/wordpress
helm get values <release-name>
helm upgrade -f panda.yaml happy-panda bitnami/wordpress
helm rollback happy-panda 1
helm uninstall happy-panda [--keep-history]
helm list [--uninstalled]
helm create deis-workflow
helm lint deis-workflow
helm package deis-workflow
helm install deis-workflow ./deis-workflow-0.1.0.tgz
helm pull <chart-name> --untar
helm template <chart-name> -f <values-file> --output-dir rendered
```
