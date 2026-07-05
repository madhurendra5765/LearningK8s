# Sub-Session 07: Chart Quality

This sub-session is part of 21-helm.

## Goal

Check a chart before installing or sharing it.

## Quality Checklist

- `helm lint` catches chart structure and template issues.
- `helm template` proves the chart renders to Kubernetes YAML.
- `kubectl apply --dry-run=client` checks rendered YAML with kubectl.
- `values.schema.json` rejects invalid values early.
- `NOTES.txt` tells learners what to do after install.

## Schema File

The chart already includes:

```text
subsessions/03-create-a-chart/message-board-chart/values.schema.json
```

This sub-session also keeps a copy of the same schema beside the README so
learners can inspect the quality file independently.

## Lint The Chart

```bash
helm lint subsessions/03-create-a-chart/message-board-chart
```

## Render And Validate YAML

PowerShell:

```bash
helm template mb-quality subsessions/03-create-a-chart/message-board-chart | kubectl apply --dry-run=client -f -
```

## Test The Schema

This should fail because replica count must be at least 1:

```bash
helm template mb-quality subsessions/03-create-a-chart/message-board-chart --set replicaCount=0
```

This should pass:

```bash
helm template mb-quality subsessions/03-create-a-chart/message-board-chart --set replicaCount=1
```

## Package The Chart

```bash
helm package subsessions/03-create-a-chart/message-board-chart --destination subsessions/07-chart-quality
```

The package file can be uploaded to a chart repository later.

## Review Prompts

1. Which command catches chart-level problems?
2. Which file validates bad values?
3. Why should `NOTES.txt` exist in a beginner chart?
