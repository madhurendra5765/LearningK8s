# Sub-Session 03: Create A Chart

This sub-session is part of 21-helm.

## Goal

Convert an existing Kubernetes YAML file into a Helm chart.

## Starting Point

The file `01-existing-message-board.yml` is a normal Kubernetes manifest with:

- a `Deployment`;
- a `Service`;
- hard-coded replicas, image tag, ports, labels, and database URL.

First, validate it:

```bash
kubectl apply --dry-run=client -f subsessions/03-create-a-chart/01-existing-message-board.yml
```

## Conversion Steps

### 1. Create The Chart Folder

The completed chart is already in `message-board-chart`. To create the same
shape manually:

```bash
helm create message-board-chart
```

Then remove the generated example templates and keep only the files this lesson
uses:

```text
message-board-chart/
  Chart.yaml
  values.yaml
  templates/
    _helpers.tpl
    deployment.yaml
    service.yaml
    NOTES.txt
```

### 2. Move Changeable Data To Values

The original YAML has hard-coded data:

```yaml
replicas: 2
image: prashantdey/appk8stutorial:1.0
port: 80
targetPort: 5000
```

The chart stores those in `message-board-chart/values.yaml`.

### 3. Replace Hard-Coded YAML With Templates

Example:

```yaml
replicas: {{ .Values.replicaCount }}
image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
```

### 4. Render Before Installing

Run from `sessions/21-helm`:

```bash
helm template mb-demo subsessions/03-create-a-chart/message-board-chart
```

If the rendered YAML looks like a normal `Deployment` and `Service`, install it:

```bash
helm install mb-demo subsessions/03-create-a-chart/message-board-chart -n helm-lab --create-namespace
kubectl get deploy,svc,pod -n helm-lab
```

## Check The App

Port-forward the Service:

```bash
kubectl port-forward svc/mb-demo-message-board 8080:80 -n helm-lab
```

Open:

```text
http://localhost:8080
```

## Cleanup

```bash
helm uninstall mb-demo -n helm-lab
kubectl delete namespace helm-lab --ignore-not-found
```

## Review Prompts

1. Which fields from the original YAML moved into `values.yaml`?
2. Why do we run `helm template` before `helm install`?
3. What release name did you install?
