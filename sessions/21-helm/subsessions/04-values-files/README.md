# Sub-Session 04: Values Files

This sub-session is part of 21-helm.

## Goal

Use values files to install the same chart differently per environment.

## Why Values Files Matter

Do not copy a chart for dev, stage, and prod. Keep one chart and pass a
different values file.

This sub-session uses the chart from sub-session 03:

```bash
subsessions/03-create-a-chart/message-board-chart
```

## Render Each Environment

Run from `sessions/21-helm`:

```bash
helm template mb-dev subsessions/03-create-a-chart/message-board-chart -f subsessions/04-values-files/values-dev.yaml
helm template mb-stage subsessions/03-create-a-chart/message-board-chart -f subsessions/04-values-files/values-stage.yaml
helm template mb-prod subsessions/03-create-a-chart/message-board-chart -f subsessions/04-values-files/values-prod.yaml
```

Compare the rendered output:

- dev has 1 replica and lighter resources;
- stage has 2 replicas;
- prod has 3 replicas and larger resources.

## Install Dev

```bash
helm install mb-dev subsessions/03-create-a-chart/message-board-chart -n helm-dev --create-namespace -f subsessions/04-values-files/values-dev.yaml
kubectl get deploy,svc,pod -n helm-dev
```

## Upgrade Dev With Stage-Like Settings

```bash
helm upgrade mb-dev subsessions/03-create-a-chart/message-board-chart -n helm-dev -f subsessions/04-values-files/values-stage.yaml
helm history mb-dev -n helm-dev
kubectl get deploy mb-dev-message-board -n helm-dev -o jsonpath="{.spec.replicas}"
```

Expected replica count after the upgrade:

```text
2
```

## Cleanup

```bash
helm uninstall mb-dev -n helm-dev
kubectl delete namespace helm-dev --ignore-not-found
```

## Review Prompts

1. Which values changed between dev and prod?
2. Why is one chart better than three copied charts?
3. Which command lets you preview an environment before installing it?
