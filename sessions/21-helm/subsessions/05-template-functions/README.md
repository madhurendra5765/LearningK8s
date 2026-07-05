# Sub-Session 05: Template Functions

This sub-session is part of 21-helm.

## Goal

Use a few common Helm template functions without losing readability.

## Functions Already Used In The Chart

Open:

```text
subsessions/03-create-a-chart/message-board-chart/templates/
```

You will see these patterns:

- `include` reuses helper templates from `_helpers.tpl`.
- `quote` wraps a value safely as a string.
- `toYaml` turns a values object into YAML.
- `nindent` indents generated YAML correctly.
- `trunc` and `trimSuffix` keep names valid for Kubernetes.

## Read The Helper File

The chart keeps repeated labels in `_helpers.tpl`:

```bash
cat subsessions/03-create-a-chart/message-board-chart/templates/_helpers.tpl
```

The important helpers are:

- `message-board.fullname`: creates release-specific names.
- `message-board.labels`: creates shared object labels.
- `message-board.selectorLabels`: creates stable selector labels.

Selector labels are intentionally separate because changing selectors can break
upgrades.

## Render And Inspect Labels

```bash
helm template mb-demo subsessions/03-create-a-chart/message-board-chart
```

Look for these labels in the output:

```yaml
app.kubernetes.io/name: message-board
app.kubernetes.io/instance: mb-demo
app.kubernetes.io/managed-by: Helm
```

## Beginner Rule

Use template functions for repeated names, labels, optional blocks, and YAML
formatting. Do not turn a first chart into a programming project. A readable
template is better than a clever template.

## Review Prompts

1. Why is `toYaml` useful for resources?
2. Why should selector labels stay stable?
3. Which helper controls the Service and Deployment names?
