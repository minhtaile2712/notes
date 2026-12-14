---
title: misc
---

```
Kubernetes
  cluster
    node (worker-machine)
      pod
control-plane
- Is composed by many components:
  - kube-apiserver (API server): exposes the Kubernetes API.
  - etcd: key value store for all cluster data.
  - kube-scheduler (scheduler): schedules pods to nodes.
  - kube-controller-manager (controller manager): run controller processes: Node controller,
    Job controller, EndpointSlice controller, ServiceAccount controller.
  - cloud-controller-manager: embeds cloud-specific control logic that interacts with cloud platforms.
- These components can be run as run as OS services (daemons) or as containers.
- Manages the worker nodes and the Pods in the cluster, manages lifecycle of containers.
node
- Maintains running pods and provides K8s runtime environment.
- Each node runs:
  - kubelet: makes sure that containers are running in a Pod.
  - kube-proxy: maintains network rules on nodes.
  - Container runtime: manages the execution and lifecycle of containers.

Kubernetes objects:
- Kubernetes objects are persistent entities in the Kubernetes system.
  Kubernetes uses these entities to represent the state of your cluster.
- To work with Kubernetes objects, use Kubernetes API. When use `kubectl`, it calls Kubernetes API.
- When use Kubernetes API to create object via `kubectl`, provide `manifest` file.
  - `manifest` are YAML containing required fields and object spec (apiVersion, kind, metadata, spec)
  - To apply: kubectl apply -f abc.yaml

kubectl config view
kubectl get nodes|events|deployments|pods|services
kubectl describe pods|...

kubectl delete service service-name
kubectl delete deployment deployment-name

kubectl logs some-pod-name

kubectl exec some-pod-name -- some-command
kubectl exec -it some-pod-name -- sh

kubectl create deployment hello-node --image=registry.k8s.io/e2e-test-images/agnhost:2.39 -- /agnhost netexec --http-port=8080

kubectl exec POD_NAME -- printenv | grep SERVICE
kubectl run curl --image=radial/busyboxplus:curl -it --rm
curl my-nginx.default.svc.cluster.local
curl my-nginx

https://github.com/kubernetes/examples/tree/master/staging/https-nginx/


Create sample deployment:
Run:
  kubectl create deployment kubernetes-bootcamp --image=gcr.io/google-samples/kubernetes-bootcamp:v1
Get pod name:
  kubectl get pods
  Or
  $POD_NAME=$(kubectl get pods -o go-template --template '{{range .items}}{{.metadata.name}}{{"\n"}}{{end}}')
Access by accessing container shell:
  kubectl exec -ti $POD_NAME -- curl http://localhost:8080
Access by proxying:
  kubectl proxy
  curl http://localhost:8001/api/v1/namespaces/default/pods/${POD_NAME}:8080/proxy/
  Or
  http://localhost:8001/api/v1/namespaces/default/pods/<POD_NAME>:8080/proxy
Access by using a NodePort service:
  kubectl expose deployment/kubernetes-bootcamp --type="NodePort" --port 8080
  Get port:
    kubectl get services
    Or
    $NODE_PORT="$(kubectl get services/kubernetes-bootcamp -o go-template='{{(index .spec.ports 0).nodePort}}')"
  curl http://localhost:$NODE_PORT
Scale up:
  kubectl get rs
  kubectl scale deployments/kubernetes-bootcamp --replicas=4
  kubectl get pods -o wide
  kubectl scale deployments/kubernetes-bootcamp --replicas=2
  kubectl get pods -o wide

kubectl describe pods
kubectl set image deployments/kubernetes-bootcamp kubernetes-bootcamp=jocatalin/kubernetes-bootcamp:v2
kubectl get pods
kubectl describe services/kubernetes-bootcamp
kubectl rollout status deployments/kubernetes-bootcamp
kubectl describe pods

kubectl set image deployments/kubernetes-bootcamp kubernetes-bootcamp=gcr.io/google-samples/kubernetes-bootcamp:v10
kubectl rollout undo deployments/kubernetes-bootcamp

kubectl port-forward --namespace default $POD_NAME 8080:16686

```
