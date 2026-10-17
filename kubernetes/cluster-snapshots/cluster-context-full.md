# Kubernetes Cluster Context (Full)
<!-- 
LLM INSTRUCTIONS:
- Comprehensive cluster snapshot for deep analysis/troubleshooting
- Health Summary: Check first for cluster state
- Anomalies: Items requiring immediate attention
- Workload Map: Deployment → Service → Ingress relationships
- Resource Analysis: Capacity planning data
- Network Policies: Zero-trust security posture
-->

**Generated:** 2026-10-17 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | CRITICAL | ⚠️ |
| Unhealthy Pods | 7 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 4635 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.36.3 |
| CNI | Cilium 1.20.0 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 178 |

### Node Details (with Taints & Labels)

#### nlk8s-ctrl01
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 8002680Ki
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-ctrl02
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** Unknown
- **CPU:** 4 | **Memory:** 8092Mi
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule, node.kubernetes.io/unreachable=:NoSchedule, node.cilium.io/agent-not-ready=:NoSchedule, node.kubernetes.io/unreachable=:NoExecute
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-ctrl03
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 8003704Ki
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node01
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** Unknown
- **CPU:** 8 | **Memory:** 10054396Ki
- **Taints:** node.kubernetes.io/unschedulable=:NoSchedule, node.kubernetes.io/unreachable=:NoSchedule, node.cilium.io/agent-not-ready=:NoSchedule, node.kubernetes.io/unreachable=:NoExecute
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node02
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 10054404Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node03
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 10054404Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node04
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 10053380Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
```
backup-gateway           backup-gateway-canary-29868521-xn2jh                              0/1   Error              0                 26h
backup-gateway           hetzner-layout-assert-29868491-b9n8r                              0/1   Error              0                 26h
backup-gateway           hetzner-layout-assert-29868491-hxxh5                              0/1   Error              0                 26h
monitoring               meshsat-status-heartbeat-29868091-2l8kl                           0/1   Error              0                 33h
monitoring               meshsat-status-heartbeat-29870064-bcxk7                           0/1   Error              0                 37m
velero                   monitoring-default-kopia-maintain-job-1790197917279-s5f69         0/1   Error              0                 23d
velero                   velero-ui-687565868b-b9xr7                                        0/1   CrashLoopBackOff   1298 (5m1s ago)   31d
```

#### Unhealthy Pod Details

**backup-gateway/backup-gateway-canary-29868521-xn2jh:**
```
Events:          <none>
```

**backup-gateway/hetzner-layout-assert-29868491-b9n8r:**
```
Events:          <none>
```

**backup-gateway/hetzner-layout-assert-29868491-hxxh5:**
```
Events:          <none>
```

**monitoring/meshsat-status-heartbeat-29868091-2l8kl:**
```
Events:                      <none>
```

**monitoring/meshsat-status-heartbeat-29870064-bcxk7:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  37m   default-scheduler  Successfully assigned monitoring/meshsat-status-heartbeat-29870064-bcxk7 to nlk8s-node04
  Normal  Pulled     37m   kubelet            spec.containers{beat}: Container image "curlimages/curl:8.14.1" already present on machine and can be accessed by the pod
  Normal  Created    37m   kubelet            spec.containers{beat}: Container created
  Normal  Started    37m   kubelet            spec.containers{beat}: Container started
```

### High Restart Pods (>3 restarts)
- argocd/argocd-application-controller-0: 61 restarts
- awx/awx-operator-controller-manager-6ffdf98f6-8jv8s: 68 restarts
- awx/my-awx-task-756d768868-bslc2: 7 restarts
- awx/my-awx-web-f9c4bb98d-wcn4j: 5 restarts
- cert-manager/cert-manager-75944f484-k8x88: 20 restarts
- cert-manager/cert-manager-cainjector-74f994b988-shnfp: 22 restarts
- cilium-spire/spire-agent-2xj9z: 276 restarts
- cilium-spire/spire-agent-bf7g7: 278 restarts
- cilium-spire/spire-agent-hpld8: 275 restarts
- cilium-spire/spire-agent-hrngt: 20 restarts
- cilium-spire/spire-agent-sm9xs: 284 restarts
- cilium-spire/spire-agent-xk8cl: 280 restarts
- cilium-spire/spire-agent-zqpt4: 288 restarts
- cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-wzdfh: 46 restarts
- cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-zl8gc: 65 restarts
- kube-system/cilium-c8kqc: 12 restarts
- kube-system/cilium-envoy-brdkr: 10 restarts
- kube-system/cilium-envoy-dzx97: 12 restarts
- kube-system/cilium-g5h5t: 10 restarts
- kube-system/cilium-operator-84c4fb58c7-jlhkp: 87 restarts
- kube-system/etcd-nlk8s-ctrl02: 11 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 26 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 18 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 7 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 60 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 20 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 56 restarts
- kube-system/kube-proxy-7jvns: 12 restarts
- kube-system/kube-proxy-jvln5: 6 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 51 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 12 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 59 restarts
- kube-system/tetragon-5gk99: 9 restarts
- kube-system/tetragon-75hdg: 32 restarts
- kube-system/tetragon-878gv: 8 restarts
- kube-system/tetragon-jz2b6: 12 restarts
- kube-system/tetragon-mdsn9: 44 restarts
- kube-system/tetragon-tbcc7: 10 restarts
- kube-system/tetragon-vbs6v: 18 restarts
- kyverno/kyverno-admission-controller-584d7f7684-6k9gg: 67 restarts
- kyverno/kyverno-reports-controller-7bbf4b866b-rq8pt: 67 restarts
- logging/loki-canary-bbplf: 14 restarts
- logging/loki-canary-xbmzr: 4 restarts
- logging/promtail-5jr9j: 6 restarts
- logging/promtail-br4rf: 5 restarts
- logging/promtail-hp5sc: 9 restarts
- logging/promtail-m2gzm: 13 restarts
- logging/promtail-ng69s: 17 restarts
- monitoring/goldpinger-fjpnh: 6 restarts
- monitoring/goldpinger-rb96x: 11 restarts
- monitoring/goldpinger-t8x65: 12 restarts
- monitoring/monitoring-grafana-7d6c5795b8-6cvtn: 17 restarts
- monitoring/monitoring-grafana-7d6c5795b8-vbrmn: 9 restarts
- monitoring/monitoring-kube-state-metrics-75f9fff55b-prwns: 47 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 187 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 10 restarts
- monitoring/monitoring-prometheus-node-exporter-88hp8: 13 restarts
- monitoring/monitoring-prometheus-node-exporter-8bq88: 5 restarts
- monitoring/monitoring-prometheus-node-exporter-vgp6b: 5 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 47 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-1: 17 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-75b84759cfvtflq: 79 restarts
- synology-csi/synology-csi-node-4nxcz: 8 restarts
- synology-csi/synology-csi-node-kxrjb: 19 restarts
- synology-csi/synology-csi-node-l72f8: 9 restarts
- synology-csi/synology-csi-node-mrqzg: 24 restarts
- synology-csi/synology-csi-node-ptwb8: 10 restarts
- synology-csi/synology-csi-node-sfdmg: 12 restarts
- synology-csi/synology-csi-node-zch7n: 47 restarts
- velero/node-agent-54dn2: 10 restarts
- velero/velero-ui-687565868b-b9xr7: 1298 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE                LAST SEEN   TYPE      REASON                 OBJECT                                                                  MESSAGE
default                  30m         Warning   PolicyViolation        clusterpolicy/restrict-seccomp-strict                                   Deployment monitoring/snmp-exporter: [autogen-check-seccomp-strict] fail; validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule autogen-check-seccomp-strict[0] failed at path /spec/template/spec/securityContext/seccompProfile/ rule autogen-check-seccomp-strict[1] failed at path /spec/template/spec/containers/0/securityContext/seccompProfile/
default                  90m         Warning   PolicyViolation        clusterpolicy/disallow-capabilities-strict                              Pod monitoring/monitoring-prometheus-node-exporter-6dl8r: [require-drop-all] fail; validation failure: Containers must drop `ALL` capabilities.
awx                      94m         Warning   PolicyViolation        pod/automation-job-42115-wfwtm                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      94m         Warning   PolicyViolation        pod/automation-job-42115-wfwtm                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      94m         Warning   PolicyViolation        pod/automation-job-42115-wfwtm                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      93m         Warning   PolicyViolation        pod/automation-job-42115-wfwtm                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      93m         Warning   PolicyViolation        pod/automation-job-42115-wfwtm                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      93m         Warning   PolicyViolation        pod/automation-job-42115-wfwtm                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      93m         Warning   PolicyViolation        pod/automation-job-42115-wfwtm                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      90m         Warning   PolicyViolation        pod/automation-job-42117-zpmcr                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      90m         Warning   PolicyViolation        pod/automation-job-42117-zpmcr                                          policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
awx                      90m         Warning   PolicyViolation        pod/automation-job-42117-zpmcr                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      90m         Warning   PolicyViolation        pod/automation-job-42117-zpmcr                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      90m         Warning   PolicyViolation        pod/automation-job-42117-zpmcr                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
```

---

## Workload Map

### Namespace: `argocd`

1/- **Deployment: argocd-applicationset-controller** (1) → Svc:argocd-applicationset-controller (ClusterIP) → Ingress:argocd.example.net
1/- **Deployment: argocd-notifications-controller** (1) → Ingress:argocd.example.net
1/- **Deployment: argocd-redis** (1) → Svc:argocd-redis (ClusterIP) → Ingress:argocd.example.net
2/- **Deployment: argocd-repo-server** (2) → Svc:argocd-repo-server (ClusterIP) → Ingress:argocd.example.net
2/- **Deployment: argocd-server** (2) → Svc:argocd-server (NodePort) → Ingress:argocd.example.net
- **StatefulSet: argocd-application-controller** (1/1)

**Secrets:**
- ExternalSecret: argocd-redis (SecretSynced)
- ExternalSecret: gitlab-common-creds (SecretSynced)
- ExternalSecret: gitlab-repo-creds (SecretSynced)

### Namespace: `awx`

1/- **Deployment: awx-operator-controller-manager** (1) → Ingress:awx.example.net
1/- **Deployment: my-awx-task** (1) → Ingress:awx.example.net
1/- **Deployment: my-awx-web** (1) → Svc:my-awx-service (NodePort) → Ingress:awx.example.net
- **StatefulSet: my-awx-postgres-15** (1/1)

**Storage:**
- PVC: my-awx-projects (50Gi, Bound, sc:nfs-sc)
- PVC: postgres-15-my-awx-postgres-15-0 (50Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)

**Secrets:**
- ExternalSecret: awx-pg-dump-s3 (SecretSynced)
- ExternalSecret: k8s-api-credentials (SecretSynced)
- ExternalSecret: npm-credentials (SecretSynced)

### Namespace: `backup-gateway`

2/- **Deployment: backup-gateway** (2) → Svc:backup-gateway (ClusterIP)

**Secrets:**
- ExternalSecret: backup-gateway-rclone (SecretSynced)

### Namespace: `bentopdf`

1/- **Deployment: bentopdf** (1) → Svc:bentopdf (ClusterIP) → Ingress:bentopdf.example.net

### Namespace: `cert-manager`

1/- **Deployment: cert-manager** (1) → Svc:cert-manager (ClusterIP)
1/- **Deployment: cert-manager-cainjector** (1)
1/- **Deployment: cert-manager-webhook** (1)

**Secrets:**
- ExternalSecret: cloudflare-api-token (SecretSynced)

### Namespace: `cilium-spire`

- **StatefulSet: spire-server** (1/1)

**Storage:**
- PVC: spire-data-spire-server-0 (1Gi, Bound, sc:nfs-client)

### Namespace: `cnpg-system`

2/- **Deployment: cnpg-cloudnative-pg** (2)

### Namespace: `echo-server`

1/- **Deployment: echo-server** (1) → Svc:echo-server (ClusterIP) → Ingress:echo.example.net

### Namespace: `external-secrets`

1/- **Deployment: external-secrets** (1) → Svc:external-secrets-cert-controller-metrics (ClusterIP)
1/- **Deployment: external-secrets-cert-controller** (1) → Svc:external-secrets-cert-controller-metrics (ClusterIP)
1/- **Deployment: external-secrets-webhook** (1) → Svc:external-secrets-webhook (ClusterIP)

### Namespace: `gatus`

1/- **Deployment: gatus** (1) → Svc:gatus (ClusterIP) → Ingress:nl-gatus.example.net

**Storage:**
- PVC: gatus-data (1Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)

### Namespace: `gitlab-agent-k8s-agent`

2/- **Deployment: k8s-agent-gitlab-agent-v2** (2)

### Namespace: `ingress-nginx`

2/- **Deployment: ingress-nginx-controller** (2)

### Namespace: `kubernetes-dashboard`

1/- **Deployment: kubernetes-dashboard-api** (1) → Svc:kubernetes-dashboard-api (ClusterIP) → Ingress:nl-k8s.example.net
1/- **Deployment: kubernetes-dashboard-auth** (1) → Svc:kubernetes-dashboard-auth (ClusterIP) → Ingress:nl-k8s.example.net
1/- **Deployment: kubernetes-dashboard-kong** (1) → Ingress:nl-k8s.example.net
1/- **Deployment: kubernetes-dashboard-metrics-scraper** (1) → Svc:kubernetes-dashboard-metrics-scraper (ClusterIP) → Ingress:nl-k8s.example.net
1/- **Deployment: kubernetes-dashboard-web** (1) → Svc:kubernetes-dashboard-web (ClusterIP) → Ingress:nl-k8s.example.net

### Namespace: `kyverno`

1/- **Deployment: kyverno-admission-controller** (1)
1/- **Deployment: kyverno-reports-controller** (1)

### Namespace: `logging`

- **StatefulSet: loki** (1/1)

**Storage:**
- PVC: storage-loki-0 (100Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)

**Secrets:**
- ExternalSecret: loki-s3-credentials (SecretSynced)

### Namespace: `monitoring`

1/- **Deployment: bgpalerter** (1) → Svc:bgpalerter (ClusterIP) → Ingress:goldpinger.example.net
2/- **Deployment: monitoring-grafana** (2) → Ingress:goldpinger.example.net
1/- **Deployment: monitoring-kube-prometheus-operator** (1) → Ingress:goldpinger.example.net
1/- **Deployment: monitoring-kube-state-metrics** (1) → Ingress:goldpinger.example.net
1/- **Deployment: snmp-exporter** (1) → Svc:snmp-exporter (ClusterIP) → Ingress:goldpinger.example.net
2/- **Deployment: thanos-query** (2) → Ingress:goldpinger.example.net
- **StatefulSet: alertmanager-monitoring-kube-prometheus-alertmanager** (2/2)
- **StatefulSet: prometheus-monitoring-kube-prometheus-prometheus** (2/2)
- **StatefulSet: thanos-compactor** (1/1)
- **StatefulSet: thanos-store** (2/2)

**Storage:**
- PVC: alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: data-thanos-compactor-0 (100Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: data-thanos-store-0 (20Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: data-thanos-store-1 (20Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: monitoring-grafana (20Gi, Bound, sc:nfs-client)
- PVC: prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0 (200Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1 (200Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)

**Secrets:**
- ExternalSecret: meshsat-status-heartbeat (SecretSynced)
- ExternalSecret: monitoring-finops-db-ro (SecretSynced)
- ExternalSecret: monitoring-grafana (SecretSynced)
- ExternalSecret: monitoring-openobserve-ro (SecretSynced)
- ExternalSecret: tg-ingest-token (SecretSynced)
- ExternalSecret: thanos-objstore-config (SecretSynced)

### Namespace: `nfs-provisioner`

1/- **Deployment: nfs-provisioner-nfs-subdir-external-provisioner** (1)

### Namespace: `pihole`

1/- **Deployment: pihole** (1) → Svc:pihole-dns-lb (LoadBalancer 10.0.X.X) → Ingress:pihole.example.net

**Storage:**
- PVC: pihole-data (1Gi, Bound, sc:nfs-client)

**Secrets:**
- ExternalSecret: pihole-credentials (SecretSynced)

### Namespace: `reloader`

1/- **Deployment: reloader-reloader** (1)

### Namespace: `synology-csi`

- **StatefulSet: synology-csi-controller** (1/1)

### Namespace: `velero`

1/- **Deployment: velero** (1) → Svc:velero-metrics (ClusterIP) → Ingress:velero.example.net
0/- **Deployment: velero-ui** (1) → Svc:velero-ui (NodePort) → Ingress:velero.example.net

**Secrets:**
- ExternalSecret: velero-repo-credentials (SecretSynced)
- ExternalSecret: velero-s3-credentials (SecretSynced)

### Namespace: `well-known`

1/- **Deployment: well-known** (1) → Svc:well-known (ClusterIP) → Ingress:status.example.net


---

## Resource Analysis

### Node Utilization
```
NAME                 CPU(cores)   CPU(%)      MEMORY(bytes)   MEMORY(%)   
nlk8s-ctrl01   578m         14%         3652Mi          46%         
nlk8s-ctrl03   1682m        42%         3711Mi          47%         
nlk8s-node02    1728m        21%         7972Mi          81%         
nlk8s-node03    1290m        16%         7242Mi          73%         
nlk8s-node04    452m         5%          4754Mi          48%         
nlk8s-node01    <unknown>    <unknown>   <unknown>       <unknown>   
nlk8s-ctrl02   <unknown>    <unknown>   <unknown>       <unknown>   
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                     CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1       1140m        2723Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0       898m         3302Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                        674m         2368Mi          
kube-system              etcd-nlk8s-ctrl03                                  658m         154Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                        142m         2191Mi          
kube-system              cilium-7rvww                                             114m         337Mi           
kube-system              cilium-jfgsw                                             99m          342Mi           
logging                  promtail-lphvc                                           97m          102Mi           
kube-system              tetragon-5gk99                                           88m          180Mi           
kube-system              cilium-qw7d6                                             69m          377Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                     CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0       898m         3302Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1       1140m        2723Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                        674m         2368Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                        142m         2191Mi          
awx                      my-awx-web-f9c4bb98d-wcn4j                               6m           1352Mi          
awx                      my-awx-task-756d768868-bslc2                             23m          1334Mi          
monitoring               bgpalerter-b7bc9c8c-kdlv5                                69m          1098Mi          
logging                  loki-0                                                   36m          741Mi           
monitoring               monitoring-grafana-7d6c5795b8-vbrmn                      10m          718Mi           
argocd                   argocd-application-controller-0                          10m          697Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
kube-system: CPU=2210m Mem=536Mi
monitoring: CPU=2200m Mem=10992Mi
awx: CPU=1855m Mem=3552Mi
ingress-nginx: CPU=1000m Mem=1024Mi
backup-gateway: CPU=850m Mem=2176Mi
logging: CPU=850m Mem=2944Mi
argocd: CPU=750m Mem=1664Mi
velero: CPU=550m Mem=832Mi
kubernetes-dashboard: CPU=400m Mem=800Mi
cnpg-system: CPU=130m Mem=400Mi
```

---

## Network & Security

### PodDisruptionBudgets
```
NAMESPACE         NAME                                              MIN AVAILABLE   MAX UNAVAILABLE   ALLOWED DISRUPTIONS   AGE
argocd            argocd-application-controller                     1               N/A               0                     323d
argocd            argocd-applicationset-controller                  1               N/A               0                     323d
argocd            argocd-redis                                      1               N/A               0                     323d
argocd            argocd-repo-server                                1               N/A               1                     323d
argocd            argocd-server                                     1               N/A               1                     323d
awx               awx-postgres-pdb                                  1               N/A               0                     323d
awx               awx-task-pdb                                      1               N/A               0                     323d
awx               awx-web-pdb                                       1               N/A               0                     323d
backup-gateway    backup-gateway                                    1               N/A               1                     23d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     323d
kube-system       coredns-pdb                                       1               N/A               1                     323d
kube-system       metrics-server-pdb                                1               N/A               0                     31d
monitoring        monitoring-grafana                                1               N/A               1                     188d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     188d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     188d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     323d
```

### CiliumNetworkPolicies
- CiliumNetworkPolicies: 5
- CiliumClusterwideNetworkPolicies: 0

**Policies by namespace:**
- backup-gateway: 1 policies
- gatus: 1 policies
- logging: 1 policies
- pihole: 1 policies
- well-known: 1 policies

### Services by Type
| Type | Count |
|------|-------|
| ClusterIP | 73 |
| NodePort | 6 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   345d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               314d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 322d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                320d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 322d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 322d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net                              10.0.X.X   80, 443   325d
awx                    awx                    nginx   awx.example.net                                 10.0.X.X   80        324d
bentopdf               bentopdf               nginx   bentopdf.example.net                            10.0.X.X   80        321d
echo-server            echo-server            nginx   echo.example.net                                10.0.X.X   80        215d
gatus                  gatus                  nginx   nl-gatus.example.net                            10.0.X.X   80, 443   304d
kube-system            hubble-ui              nginx   nl-hubble.example.net                           10.0.X.X   80        309d
kubernetes-dashboard   kubernetes-dashboard   nginx   nl-k8s.example.net                              10.0.X.X   80        308d
monitoring             goldpinger             nginx   goldpinger.example.net                          10.0.X.X   80        313d
monitoring             grafana                nginx   grafana.example.net                             10.0.X.X   80        324d
monitoring             prometheus             nginx   nl-prometheus.example.net                       10.0.X.X   80        308d
monitoring             thanos-query           nginx   nl-thanos.example.net                           10.0.X.X   80        309d
pihole                 pihole-ingress         nginx   pihole.example.net                              10.0.X.X   80        326d
velero                 velero-ui              nginx   velero.example.net                              10.0.X.X   80        325d
well-known             well-known             nginx   status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   303d
```

---

## Storage

| Metric | Count |
|--------|-------|
| StorageClasses | 10 |
| PersistentVolumes | 15 |
| PersistentVolumeClaims | 14 |

### StorageClasses
```
NAME                                      PROVISIONER                                                     RECLAIMPOLICY   VOLUMEBINDINGMODE   ALLOWVOLUMEEXPANSION   AGE
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   326d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   346d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   323d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   323d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   323d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   323d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   323d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   323d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   323d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   323d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 19 |
| Certificates | 22 |
| ServiceMonitors | 32 |
| CiliumNetworkPolicies | 5 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          325d   false
weekly-backup   Enabled   0 3 * * 0   6d           325d   false
```

### Recent Backups (last 5)
```

```

---

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	10      	2026-08-22 21:03:45.885765007 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	4       	2026-08-16 20:22:17.02474649 +0000 UTC 	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	23      	2026-08-16 19:52:42.423404071 +0000 UTC	deployed	cilium-1.20.0                         	1.20.0     
cnpg                	cnpg-system           	1       	2026-08-23 18:35:22.841169369 +0000 UTC	deployed	cloudnative-pg-0.29.0                 	1.30.0     
external-secrets    	external-secrets      	3       	2026-08-16 19:44:17.756739716 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	17      	2026-09-26 07:25:33.516214415 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	8       	2026-08-16 19:44:19.392287363 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
kyverno             	kyverno               	1       	2026-09-20 11:39:18.941723567 +0000 UTC	deployed	kyverno-3.9.1                         	v1.19.1    
kyverno-policies    	kyverno               	1       	2026-09-20 11:39:56.894631411 +0000 UTC	deployed	kyverno-policies-3.9.1                	v1.19.1    
loki                	logging               	18      	2026-09-25 01:35:16.010887664 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
metrics-server      	kube-system           	1       	2026-09-15 13:27:45.896794695 +0000 UTC	deployed	metrics-server-3.14.0                 	0.9.0      
monitoring          	monitoring            	40      	2026-10-06 13:46:58.639588713 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
reloader            	reloader              	1       	2026-09-15 00:36:24.969024643 +0000 UTC	deployed	reloader-2.2.17                       	v1.4.22    
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   325d
awx                      Active   346d
backup-gateway           Active   23d
bentopdf                 Active   321d
cert-manager             Active   320d
cilium-secrets           Active   322d
cilium-spire             Active   322d
cnpg-system              Active   54d
default                  Active   347d
echo-server              Active   215d
external-secrets         Active   321d
gatus                    Active   304d
gitlab-agent-k8s-agent   Active   326d
ingress-nginx            Active   345d
kube-node-lease          Active   347d
kube-public              Active   347d
kube-system              Active   347d
kubernetes-dashboard     Active   308d
kyverno                  Active   26d
logging                  Active   320d
monitoring               Active   346d
nfs-provisioner          Active   345d
opentofu-ns              Active   345d
pihole                   Active   326d
production               Active   326d
reloader                 Active   32d
synology-csi             Active   323d
velero                   Active   325d
well-known               Active   303d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           325d
argocd                   argocd-notifications-controller                   1/1     1            1           216d
argocd                   argocd-redis                                      1/1     1            1           325d
argocd                   argocd-repo-server                                2/2     2            2           325d
argocd                   argocd-server                                     2/2     2            2           325d
awx                      awx-operator-controller-manager                   1/1     1            1           346d
awx                      my-awx-task                                       1/1     1            1           346d
awx                      my-awx-web                                        1/1     1            1           346d
backup-gateway           backup-gateway                                    2/2     2            2           23d
bentopdf                 bentopdf                                          1/1     1            1           321d
cert-manager             cert-manager                                      1/1     1            1           320d
cert-manager             cert-manager-cainjector                           1/1     1            1           320d
cert-manager             cert-manager-webhook                              1/1     1            1           320d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           54d
echo-server              echo-server                                       1/1     1            1           215d
external-secrets         external-secrets                                  1/1     1            1           321d
external-secrets         external-secrets-cert-controller                  1/1     1            1           321d
external-secrets         external-secrets-webhook                          1/1     1            1           321d
gatus                    gatus                                             1/1     1            1           304d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           326d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           345d
kube-system              cilium-operator                                   1/1     1            1           322d
kube-system              clustermesh-apiserver                             1/1     1            1           314d
kube-system              coredns                                           2/2     2            2           347d
kube-system              hubble-relay                                      1/1     1            1           322d
kube-system              hubble-ui                                         1/1     1            1           322d
kube-system              metrics-server                                    1/1     1            1           31d
kube-system              tetragon-operator                                 1/1     1            1           301d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           308d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           308d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           308d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           308d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           308d
kyverno                  kyverno-admission-controller                      1/1     1            1           26d
kyverno                  kyverno-reports-controller                        1/1     1            1           26d
monitoring               bgpalerter                                        1/1     1            1           306d
monitoring               monitoring-grafana                                2/2     2            2           188d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           188d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           188d
monitoring               snmp-exporter                                     1/1     1            1           308d
monitoring               thanos-query                                      2/2     2            2           309d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           345d
pihole                   pihole                                            1/1     1            1           321d
reloader                 reloader-reloader                                 1/1     1            1           32d
velero                   velero                                            1/1     1            1           325d
velero                   velero-ui                                         0/1     1            0           325d
well-known               well-known                                        1/1     1            1           303d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     325d
awx            my-awx-postgres-15                                     1/1     346d
cilium-spire   spire-server                                           1/1     322d
logging        loki                                                   1/1     301d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     188d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     188d
monitoring     thanos-compactor                                       1/1     31d
monitoring     thanos-store                                           2/2     309d
synology-csi   synology-csi-controller                                1/1     323d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           5         5         5       5            5           <none>                   322d
kube-system    cilium                                7         7         5       7            5           kubernetes.io/os=linux   322d
kube-system    cilium-envoy                          7         7         5       7            5           kubernetes.io/os=linux   322d
kube-system    kube-proxy                            7         7         5       7            5           kubernetes.io/os=linux   61d
kube-system    tetragon                              5         5         5       5            5           <none>                   301d
logging        loki-canary                           3         3         3       3            3           <none>                   309d
logging        promtail                              5         5         5       5            5           <none>                   320d
monitoring     goldpinger                            5         5         5       5            5           <none>                   313d
monitoring     monitoring-prometheus-node-exporter   5         5         5       5            5           kubernetes.io/os=linux   188d
synology-csi   synology-csi-node                     7         7         5       7            5           <none>                   323d
velero         node-agent                            3         3         3       3            3           <none>                   80d
```

---

*Full cluster context dump - v3.1.0*
