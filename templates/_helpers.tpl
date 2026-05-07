{{/*
Generate a random value or reuse existing from Kubernetes
*/}}
{{- define "secrets-chart.randomValue" -}}
{{- $root := index . 0 -}}
{{- $secretName := index . 1 -}}
{{- $key := index . 2 -}}
{{- $config := index . 3 -}}
{{- $length := int (default 16 $config.length) -}}
{{- $type := $config.type | default "alphaNum" -}}
{{- $existing := lookup "v1" "Secret" $root.Release.Namespace $secretName -}}
{{- if and $existing (index $existing.data $key) -}}
{{- index $existing.data $key -}}
{{- else -}}
{{- if eq $type "alpha" -}}
{{ randAlpha $length | b64enc }}
{{- else if eq $type "alphaNum" -}}
{{ randAlphaNum $length | b64enc }}
{{- else if eq $type "alphanum" -}}
{{ randAlphaNum $length | b64enc }}
{{- else if eq $type "numeric" -}}
{{ randNumeric $length | b64enc }}
{{- else if eq $type "ascii" -}}
{{ randAscii $length | b64enc }}
{{- end -}}
{{- end -}}
{{- end -}}
