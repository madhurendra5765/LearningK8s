# Sub-Session 02: Install A Chart

This sub-session is part of 21-helm.

## Goal

Install a chart from a public repository and inspect the release lifecycle.

## Why This Comes Before Creating A Chart

Before writing templates, learners should see what Helm does in a cluster:

- downloads chart metadata from a repository;
- renders Kubernetes YAML;
- applies that YAML;
- stores release history.

## Install A Small Demo Chart

Add the Bitnami chart repository:

```bash
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update
```

Search for a simple chart:

```bash
helm search repo bitnami/nginx
```

Install one release:

```bash
helm install web-demo bitnami/nginx -n helm-lab --create-namespace --set service.type=ClusterIP
```

## Inspect The Release

```bash
helm list -n helm-lab
helm status web-demo -n helm-lab
helm get values web-demo -n helm-lab
helm get manifest web-demo -n helm-lab
kubectl get all -n helm-lab
```

Important observation: `helm get manifest` shows the Kubernetes YAML Helm
installed. Helm is still managing normal Kubernetes resources.

## Upgrade With One Value

Scale the demo release to 2 replicas:

```bash
helm upgrade web-demo bitnami/nginx -n helm-lab --set service.type=ClusterIP --set replicaCount=2
helm history web-demo -n helm-lab
kubectl get deploy -n helm-lab
```

## Cleanup

```bash
helm uninstall web-demo -n helm-lab
kubectl delete namespace helm-lab --ignore-not-found
```

## Review Prompts

1. Which command shows installed releases?
2. Which command shows the rendered Kubernetes YAML?
3. What changed after `helm upgrade`?
