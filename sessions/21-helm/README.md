# Session 21: Helm

This session teaches Kubernetes packaging with Helm from the ground up.

By the end of this session a learner should be able to take an existing
Kubernetes `Deployment` and `Service` YAML file, move the repeated parts into
`values.yaml`, render the result with `helm template`, install it, upgrade it,
rollback it, and check chart quality.

## Prerequisites

- A working Kubernetes cluster.
- `kubectl` configured for that cluster.
- Helm 3 installed.

Check your tools:

```bash
kubectl version --client
helm version
```

## Learning Flow

1. Learn the words Helm uses: chart, template, values, release, revision.
2. Install a ready-made chart so the release lifecycle is visible first.
3. Convert an existing Kubernetes YAML file into a local chart.
4. Move environment differences into values files.
5. Use small template functions and helpers to remove duplication.
6. Practice upgrade and rollback.
7. Run chart quality checks before sharing the chart.

## Sub-Session Order

1. `01-helm-concepts`: chart, release, values, templates.
2. `02-install-a-chart`: install, inspect, and uninstall a release.
3. `03-create-a-chart`: convert existing Kubernetes YAML into a chart.
4. `04-values-files`: dev, stage, prod values.
5. `05-template-functions`: conditionals, loops, helpers.
6. `06-upgrade-and-rollback`: release lifecycle.
7. `07-chart-quality`: linting, schema, notes, chart testing.

## Useful Commands

```bash
helm repo add <name> <url>
helm repo update
helm install <release> <chart> -n <namespace> --create-namespace
helm list -A
helm status <release> -n <namespace>
helm get values <release> -n <namespace>
helm template <release> <chart>
helm upgrade <release> <chart> -n <namespace> -f values.yaml
helm rollback <release> <revision>
helm lint <chart>
helm uninstall <release> -n <namespace>
```

## Review Questions

1. What is the difference between a chart and a release?
2. Why should values differ by environment?
3. What does `helm template` show?
4. When would you rollback a release?
