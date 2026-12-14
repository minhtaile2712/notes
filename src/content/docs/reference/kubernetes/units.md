---
title: units
---

# Pods

- Pods are the smallest deployable units of computing can be created and managed.
- Each Pod is meant to run a single instance of a given application.

![test](test.drawio.svg)

```mermaid
graph LR
    subgraph Pod
        subgraph containers
            c1[container] ~~~ c2[container]
        end
        subgraph resources
            db([storage]) ~~~ net{{networking}}
        end
        containers ~~~ resources
    end
```

ok

```mermaid
graph LR
    subgraph Pod
        direction TB
        container-1 ~~~ container-2 ~~~ container-3
    end

    subgraph Host["(logical) host"]
        direction TB
        application-1 ~~~ application-2 ~~~ application-3
    end

    Pod --- Host
```

Single container pod

```mermaid
graph LR
    subgraph Pod
        container-1
    end
```

Multiple containers pod

```mermaid
graph LR
    subgraph Pod
        direction LR
        container-1 ~~~ container-2 ~~~ container-3
    end
```

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: nginx
spec:
  containers:
    - name: nginx
      image: nginx:1.14.2
      ports:
        - containerPort: 80
```

```bash
kubectl apply -f https://k8s.io/examples/pods/simple-pod.yaml
```

Workload resources:

- Deployment
- StatefulSet
- DaemonSet
- Job
