---
title: context
---

# kubernetes context

A Kubernetes cluster context is a set of access parameters (like cluster, namespace, and user credentials) that defines how you connect to a specific Kubernetes cluster.
When you have multiple clusters, contexts help you switch between them easily without needing to reconfigure your environment each time.

```sh
# get current context
kubectl config current-context

# list available contexts
kubectl config get-contexts

# change context
kubectl config use-context <context-name>
```

## Kubeconfigs

```yaml
apiVersion: v1
clusters:
  - cluster:
      certificate-authority-data: LS0tLS1CRUd
      server: https://kubernetes.docker.internal:6443
    name: docker-desktop
contexts:
  - context:
      cluster: docker-desktop
      user: docker-desktop
    name: docker-desktop
current-context: docker-desktop
kind: Config
preferences: {}
users:
  - name: docker-desktop
    user:
      client-certificate-data: LS0tLS1CRUd
      client-key-data: LS0tLS1CRUd
```
