{{- define "quaystone.labels" -}}
app.kubernetes.io/part-of: quaystone
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end -}}

{{- define "quaystone.image" -}}
{{ .root.Values.imageRegistry }}/{{ .image }}:{{ .tag }}
{{- end -}}

{{- define "quaystone.restrictedContainer" -}}
securityContext:
  runAsNonRoot: true
  allowPrivilegeEscalation: false
  readOnlyRootFilesystem: true
  capabilities:
    drop: ["ALL"]
  seccompProfile:
    type: RuntimeDefault
{{- end -}}
