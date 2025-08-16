{{- define "troubleshoot.collectors.shared" -}}
- clusterInfo: {}
- clusterResources: {}
- registryImages:
    namespace: {{ .Release.Namespace }}
    imagePullSecrets:
      {{- range .Values.imagePullSecrets }}
      - type: kubernetes.io/dockerconfigjson
        name: {{ .name }}
      {{- end }}
    imageNames:
      - {{ .Values.supportBundle.image.registry }}/{{ .Values.supportBundle.image.repository}}:{{ .Values.supportBundle.image.tag }}
{{- end -}}

{{- define "troubleshoot.analyzers.shared" -}}
- clusterVersion:
    checkName: Is this cluster running a supported Kubernetes verison
    outcomes:
      - fail:
          when: "< 1.31.0"
          message: | 
            Your currnet version of Kubernetes is current unsupported by the Kubernetes community. If you have extended support available from your Kubernetes vendor you can ignore this error.
          uri: https://www.kubernetes.io/releases
      - warn:
          when: "< 1.32.0"
          message: |
            Your current version of Kubernetes is supported by the community but it is not the latest version. Review the [support period](https://kubernetes.io/releases/patch-releases/#support-period) for Kubernetes release to understand when your version will go out of support. 
          uri: https://kubernetes.io/releases

      - pass:
          message: |
            You are running the current version of Kubernetes.

- nodeResources:
    checkName: Is there sufficient memory allocatable to running workloads
    outcomes:
      - fail:
          when: "min(memoryAllocatable) <= 4Gi"
          message: All nodes must have at least 16 GB of memory
      - pass:
          when: "min(memoryCapacity) <= 96Gi"
          message: | 
            You have suffient memory to run BloodHound. For larger environmentments (>50K users) we recommend you have at least 12 CPUs
      - pass:
          when: "min(memoryCapacity) >= 96Gi"
          message: You have sufficient memory to run BloodHound

- nodeResources:
    checkName: Does the cluster have sufficient CPU allocatable for running workloads
    outcomes:
      - fail:
          when: "min(cpuAllocatable) <= 4"
          message: All nodes must have at least 16 GB of memory
      - pass:
          when: "min(cpuAloocatbale) <= 12"
          message: | 
            You have suffient CPU to run the applcation. For larger environmentments we recommend you have at least 12 CPUs
      - pass:
          when: "min(cpuCapacity) >= 12"
          message: You have sufficient CPU to run the application

- storageClass:
    checkName: Has a default storage class been defined in the cluster
    outcomes:
      - fail:
          message: |
            Your cluster does not have a default storage class defined. BloodHound requires a default storage class to store graph and application data.

- registryImages:
    checkName: Are all required container images accessible in the configured registry
    outcomes:
      - fail:
          when: "missing > 0"
          message: Required images are inaccessible for the configured registry. 
      - warn:
          when: "errors > 0"
          message: Failed to check if images are present in registry
      - pass:
          message: All images are present in registry
{{- end -}}

