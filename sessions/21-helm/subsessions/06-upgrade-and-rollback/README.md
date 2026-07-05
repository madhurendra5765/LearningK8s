# Sub-Session 06: Upgrade And Rollback

This sub-session is part of 21-helm.

## Goal

Practice install, upgrade, history, rollback, and uninstall.

## Install Version 1

Run from `sessions/21-helm`:

```bash
helm install mb-release subsessions/03-create-a-chart/message-board-chart -n helm-release --create-namespace -f subsessions/04-values-files/values-dev.yaml
helm history mb-release -n helm-release
kubectl get deploy mb-release-message-board -n helm-release -o jsonpath="{.spec.replicas}"
```

Expected replica count:

```text
1
```

## Upgrade The Release

Upgrade with stage values:

```bash
helm upgrade mb-release subsessions/03-create-a-chart/message-board-chart -n helm-release -f subsessions/04-values-files/values-stage.yaml
helm history mb-release -n helm-release
kubectl get deploy mb-release-message-board -n helm-release -o jsonpath="{.spec.replicas}"
```

Expected replica count:

```text
2
```

## See What Changed

```bash
helm get values mb-release -n helm-release
helm get manifest mb-release -n helm-release
```

## Roll Back

Rollback to revision 1:

```bash
helm rollback mb-release 1 -n helm-release
helm history mb-release -n helm-release
kubectl get deploy mb-release-message-board -n helm-release -o jsonpath="{.spec.replicas}"
```

Expected replica count after rollback:

```text
1
```

## Cleanup

```bash
helm uninstall mb-release -n helm-release
kubectl delete namespace helm-release --ignore-not-found
```

## Review Prompts

1. Which command shows release revisions?
2. What changed between revision 1 and revision 2?
3. Why is rollback safer when chart values are committed to Git?
