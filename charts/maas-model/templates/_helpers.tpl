{{- define "maas-model.user" -}}
{{- required "USER_NAME is required (your OpenShift user, e.g. user1)" .Values.USER_NAME -}}
{{- end -}}
{{- define "maas-model.imageNamespace" -}}
{{- .Values.imageNamespace | default (printf "%s-canopy" (include "maas-model.user" .)) -}}
{{- end -}}
