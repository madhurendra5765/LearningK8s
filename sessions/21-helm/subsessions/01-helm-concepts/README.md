# Sub-Session 01: Helm Concepts

This sub-session is part of 21-helm.

## Goal

Understand the basic Helm vocabulary before running commands.

## Mental Model

Helm does not replace Kubernetes objects. Helm generates Kubernetes YAML and
tracks the install history of that YAML.

- **Chart**: a folder that contains templates and default values.
- **Template**: a Kubernetes YAML file with placeholders such as
  `{{ .Values.replicaCount }}`.
- **Values**: the input data that fills those placeholders.
- **Release**: one installed copy of a chart in a cluster.
- **Revision**: one saved version of a release after install or upgrade.

Plain Kubernetes YAML usually repeats values:

```yaml
replicas: 2
image: prashantdey/appk8stutorial:1.0
targetPort: 5000
```

In Helm, those values move to `values.yaml`:

```yaml
replicaCount: 2
image:
  repository: prashantdey/appk8stutorial
  tag: "1.0"
service:
  targetPort: 5000
```

The template reads them:

```yaml
replicas: {{ .Values.replicaCount }}
image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
containerPort: {{ .Values.service.targetPort }}
```

## First Commands

Run these from `sessions/21-helm` after sub-session 03 creates the chart:

```bash
helm template mb-demo subsessions/03-create-a-chart/message-board-chart
helm install mb-demo subsessions/03-create-a-chart/message-board-chart -n helm-lab --create-namespace
helm list -n helm-lab
helm uninstall mb-demo -n helm-lab
```

For now, read the command names:

- `template` means "show the YAML, do not install it".
- `install` means "create a release in the cluster".
- `list` means "show installed releases".
- `uninstall` means "remove the release".

## Review Prompts

1. What is the difference between a chart and a release?
2. Does Helm create Kubernetes YAML or replace Kubernetes YAML?
3. Why is `helm template` a safe first command for beginners?
