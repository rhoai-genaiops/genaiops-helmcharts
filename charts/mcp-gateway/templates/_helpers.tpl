{{- define "mcp-gateway.host" -}}
{{ printf "%s-%s.%s.svc.cluster.local" .Values.gatewayName .Values.gatewayClassName .Release.Namespace }}
{{- end }}
