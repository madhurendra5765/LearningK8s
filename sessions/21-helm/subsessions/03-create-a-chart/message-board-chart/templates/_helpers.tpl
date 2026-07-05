{{/*
Return the application name.
*/}}
{{- define "message-board.name" -}}
{{- .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Return the release-specific resource name.
*/}}
{{- define "message-board.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "message-board.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Labels shared by every object in this chart.
*/}}
{{- define "message-board.labels" -}}
app.kubernetes.io/name: {{ include "message-board.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | quote }}
{{- end -}}

{{/*
Selector labels must stay stable across upgrades.
*/}}
{{- define "message-board.selectorLabels" -}}
app.kubernetes.io/name: {{ include "message-board.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
