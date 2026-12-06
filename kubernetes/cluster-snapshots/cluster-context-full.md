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

**Generated:** 2026-12-06 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | DEGRADED | ⚠️ |
| Unhealthy Pods | 5 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 23095 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.36.3 |
| CNI | Cilium 1.20.0 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 177 |

### Node Details (with Taints & Labels)

#### nlk8s-ctrl01
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 8002620Ki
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
- **CPU:** 4 | **Memory:** 8003648Ki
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
- **CPU:** 8 | **Memory:** 10054348Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node03
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 10054352Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node04
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 10053332Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
```
awx                      automation-job-46784-jr97q                                        1/1   Terminating        0                   16s
monitoring               meshsat-status-heartbeat-29940727-5bmt9                           0/1   Error              0                   22h
monitoring               meshsat-status-heartbeat-29941660-phhgp                           0/1   Error              0                   7h21m
monitoring               meshsat-status-heartbeat-29941969-n6jql                           0/1   Error              0                   132m
velero                   monitoring-default-kopia-maintain-job-1790197917279-s5f69         0/1   Error              0                   73d
velero                   velero-ui-687565868b-b9xr7                                        0/1   CrashLoopBackOff   16171 (4m45s ago)   81d
```

#### Unhealthy Pod Details

**awx/automation-job-46784-jr97q:**
```
Events:
  Type     Reason           Age   From               Message
  ----     ------           ----  ----               -------
  Warning  PolicyViolation  16s   kyverno-admission  policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
  Warning  PolicyViolation  16s   kyverno-admission  policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
  Warning  PolicyViolation  16s   kyverno-admission  policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
  Warning  PolicyViolation  16s   kyverno-admission  policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
  Warning  PolicyViolation  16s   kyverno-admission  policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
  Normal   Scheduled        16s   default-scheduler  Successfully assigned awx/automation-job-46784-jr97q to nlk8s-node04
  Normal   Pulled           15s   kubelet            spec.containers{worker}: Container image "10.0.X.X:5555/awx-ee-maintenance:latest" already present on machine and can be accessed by the pod
  Normal   Created          14s   kubelet            spec.containers{worker}: Container created
```

**monitoring/meshsat-status-heartbeat-29940727-5bmt9:**
```
Events:                      <none>
```

**monitoring/meshsat-status-heartbeat-29941660-phhgp:**
```
Events:                      <none>
```

**monitoring/meshsat-status-heartbeat-29941969-n6jql:**
```
Events:                      <none>
```

**velero/monitoring-default-kopia-maintain-job-1790197917279-s5f69:**
```
Events:
  Type     Reason           Age   From          Message
  ----     ------           ----  ----          -------
  Warning  PolicyViolation  57m   kyverno-scan  policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
  Warning  PolicyViolation  57m   kyverno-scan  policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
  Warning  PolicyViolation  57m   kyverno-scan  policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
  Warning  PolicyViolation  57m   kyverno-scan  policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
```

### High Restart Pods (>3 restarts)
- argocd/argocd-application-controller-0: 163 restarts
- argocd/argocd-repo-server-7dfc645f84-hqhdh: 56 restarts
- argocd/argocd-repo-server-7dfc645f84-xklbn: 4 restarts
- argocd/argocd-server-64dd47d8bf-ntq7c: 29 restarts
- awx/awx-operator-controller-manager-6ffdf98f6-8jv8s: 378 restarts
- awx/my-awx-task-756d768868-bslc2: 11 restarts
- awx/my-awx-web-f9c4bb98d-wcn4j: 10 restarts
- backup-gateway/backup-gateway-55f78944f6-chbwm: 5 restarts
- cert-manager/cert-manager-75944f484-k8x88: 66 restarts
- cert-manager/cert-manager-cainjector-74f994b988-shnfp: 78 restarts
- cert-manager/cert-manager-webhook-76ccbc5994-whqc8: 4 restarts
- cilium-spire/spire-agent-2xj9z: 277 restarts
- cilium-spire/spire-agent-bf7g7: 282 restarts
- cilium-spire/spire-agent-hpld8: 279 restarts
- cilium-spire/spire-agent-hrngt: 20 restarts
- cilium-spire/spire-agent-sm9xs: 285 restarts
- cilium-spire/spire-agent-xk8cl: 281 restarts
- cilium-spire/spire-agent-zqpt4: 288 restarts
- cilium-spire/spire-server-0: 8 restarts
- cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-wzdfh: 251 restarts
- cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-zl8gc: 264 restarts
- echo-server/echo-server-7b46895b56-bzhct: 4 restarts
- external-secrets/external-secrets-cert-controller-7b5c8c9659-z4lhs: 4 restarts
- external-secrets/external-secrets-webhook-57bfc8987-qw62w: 4 restarts
- ingress-nginx/ingress-nginx-controller-8445475547-qjwpd: 4 restarts
- kube-system/cilium-9t574: 5 restarts
- kube-system/cilium-c8kqc: 12 restarts
- kube-system/cilium-envoy-brdkr: 10 restarts
- kube-system/cilium-envoy-dzx97: 12 restarts
- kube-system/cilium-envoy-nwfj5: 5 restarts
- kube-system/cilium-envoy-z9854: 7 restarts
- kube-system/cilium-g5h5t: 10 restarts
- kube-system/cilium-operator-84c4fb58c7-jlhkp: 381 restarts
- kube-system/cilium-qw7d6: 7 restarts
- kube-system/coredns-589f44dc88-t2hc7: 4 restarts
- kube-system/etcd-nlk8s-ctrl01: 6 restarts
- kube-system/etcd-nlk8s-ctrl02: 11 restarts
- kube-system/etcd-nlk8s-ctrl03: 77 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 51 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 18 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 127 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 242 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 20 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 235 restarts
- kube-system/kube-proxy-7jvns: 12 restarts
- kube-system/kube-proxy-jvln5: 6 restarts
- kube-system/kube-proxy-sg86x: 7 restarts
- kube-system/kube-proxy-xhgkv: 5 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 232 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 12 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 241 restarts
- kube-system/metrics-server-7f76dc54d5-gvlpm: 5 restarts
- kube-system/tetragon-5gk99: 11 restarts
- kube-system/tetragon-75hdg: 32 restarts
- kube-system/tetragon-878gv: 9 restarts
- kube-system/tetragon-jz2b6: 20 restarts
- kube-system/tetragon-mdsn9: 44 restarts
- kube-system/tetragon-tbcc7: 12 restarts
- kube-system/tetragon-vbs6v: 26 restarts
- kubernetes-dashboard/kubernetes-dashboard-auth-8f5d95bd5-fxp2n: 4 restarts
- kubernetes-dashboard/kubernetes-dashboard-metrics-scraper-7685fd8b77-lvn4g: 4 restarts
- kyverno/kyverno-admission-controller-584d7f7684-6k9gg: 332 restarts
- kyverno/kyverno-reports-controller-7bbf4b866b-rq8pt: 339 restarts
- logging/loki-0: 20 restarts
- logging/loki-canary-bbplf: 14 restarts
- logging/loki-canary-n69w2: 4 restarts
- logging/loki-canary-xbmzr: 8 restarts
- logging/loki-canary-zhxrk: 4 restarts
- logging/promtail-5jr9j: 7 restarts
- logging/promtail-94tkz: 4 restarts
- logging/promtail-br4rf: 9 restarts
- logging/promtail-hp5sc: 13 restarts
- logging/promtail-lphvc: 4 restarts
- logging/promtail-m2gzm: 13 restarts
- logging/promtail-ng69s: 17 restarts
- monitoring/bgpalerter-b7bc9c8c-kdlv5: 33 restarts
- monitoring/goldpinger-fjpnh: 12 restarts
- monitoring/goldpinger-gb4mq: 21 restarts
- monitoring/goldpinger-rb96x: 11 restarts
- monitoring/goldpinger-scljk: 6 restarts
- monitoring/goldpinger-t8x65: 12 restarts
- monitoring/monitoring-grafana-7d6c5795b8-6cvtn: 42 restarts
- monitoring/monitoring-grafana-7d6c5795b8-vbrmn: 38 restarts
- monitoring/monitoring-kube-prometheus-operator-67d8d4c647-dhmmb: 31 restarts
- monitoring/monitoring-kube-state-metrics-75f9fff55b-prwns: 223 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 187 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 23 restarts
- monitoring/monitoring-prometheus-node-exporter-88hp8: 13 restarts
- monitoring/monitoring-prometheus-node-exporter-8bq88: 9 restarts
- monitoring/monitoring-prometheus-node-exporter-vgp6b: 9 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 48 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-0: 5 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-1: 143 restarts
- monitoring/thanos-compactor-0: 4 restarts
- monitoring/thanos-query-5f9b54bf4-cjxr2: 4 restarts
- monitoring/thanos-store-1: 4 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-75b84759cfvtflq: 381 restarts
- reloader/reloader-reloader-59cd5bfbd4-kndb5: 4 restarts
- synology-csi/synology-csi-controller-0: 4 restarts
- synology-csi/synology-csi-node-4nxcz: 10 restarts
- synology-csi/synology-csi-node-kxrjb: 27 restarts
- synology-csi/synology-csi-node-l72f8: 11 restarts
- synology-csi/synology-csi-node-mrqzg: 24 restarts
- synology-csi/synology-csi-node-ptwb8: 12 restarts
- synology-csi/synology-csi-node-sfdmg: 20 restarts
- synology-csi/synology-csi-node-zch7n: 47 restarts
- velero/node-agent-54dn2: 10 restarts
- velero/node-agent-sm5xl: 6 restarts
- velero/velero-f7fc5f448-4tcfl: 4 restarts
- velero/velero-ui-687565868b-b9xr7: 16171 restarts
- well-known/well-known-7b9498f5f5-sf659: 4 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE                LAST SEEN   TYPE      REASON            OBJECT                                                                  MESSAGE
default                  57m         Warning   PolicyViolation   clusterpolicy/restrict-seccomp-strict                                   ReplicaSet monitoring/bgpalerter-76cc876c6c: [autogen-check-seccomp-strict] fail; validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule autogen-check-seccomp-strict[0] failed at path /spec/template/spec/securityContext/seccompProfile/ rule autogen-check-seccomp-strict[1] failed at path /spec/template/spec/initContainers/0/securityContext/
velero                   57m         Warning   PolicyViolation   replicaset/velero-ui-687565868b                                         policy restrict-seccomp-strict/autogen-check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule autogen-check-seccomp-strict[0] failed at path /spec/template/spec/securityContext/seccompProfile/ rule autogen-check-seccomp-strict[1] failed at path /spec/template/spec/containers/0/securityContext/
awx                      37m         Warning   PolicyViolation   pod/automation-job-46780-g64zd                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      37m         Warning   PolicyViolation   pod/automation-job-46780-g64zd                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      37m         Warning   PolicyViolation   pod/automation-job-46780-g64zd                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      36m         Warning   PolicyViolation   pod/automation-job-46780-g64zd                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      36m         Warning   PolicyViolation   pod/automation-job-46780-g64zd                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      36m         Warning   PolicyViolation   pod/automation-job-46780-g64zd                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      36m         Warning   PolicyViolation   pod/automation-job-46780-g64zd                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      31m         Warning   PolicyViolation   pod/automation-job-46782-6rl9p                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      31m         Warning   PolicyViolation   pod/automation-job-46782-6rl9p                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      31m         Warning   PolicyViolation   pod/automation-job-46782-6rl9p                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      31m         Warning   PolicyViolation   pod/automation-job-46782-6rl9p                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      31m         Warning   PolicyViolation   pod/automation-job-46782-6rl9p                                          policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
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
nlk8s-ctrl01   1201m        30%         4144Mi          53%         
nlk8s-ctrl03   1636m        40%         3610Mi          46%         
nlk8s-node02    6114m        76%         8611Mi          87%         
nlk8s-node03    3621m        45%         6984Mi          71%         
nlk8s-node04    331m         4%          4863Mi          49%         
nlk8s-node01    <unknown>    <unknown>   <unknown>       <unknown>   
nlk8s-ctrl02   <unknown>    <unknown>   <unknown>       <unknown>   
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                1837m        3487Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 952m         2101Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                920m         3454Mi          
kube-system              cilium-7rvww                                                      890m         340Mi           
velero                   weekly-backup-20261206030041-lpb6j                                871m         176Mi           
kube-system              cilium-jfgsw                                                      396m         359Mi           
kube-system              etcd-nlk8s-ctrl03                                           357m         163Mi           
backup-gateway           backup-gateway-55f78944f6-chbwm                                   330m         569Mi           
kube-system              tetragon-5gk99                                                    321m         166Mi           
ingress-nginx            ingress-nginx-controller-8445475547-tk9lm                         256m         141Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                1837m        3487Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                920m         3454Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 952m         2101Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 98m          1953Mi          
awx                      my-awx-task-756d768868-bslc2                                      94m          1401Mi          
awx                      my-awx-web-f9c4bb98d-wcn4j                                        59m          1347Mi          
logging                  loki-0                                                            67m          973Mi           
monitoring               monitoring-grafana-7d6c5795b8-vbrmn                               8m           703Mi           
monitoring               monitoring-grafana-7d6c5795b8-6cvtn                               81m          690Mi           
monitoring               bgpalerter-b7bc9c8c-kdlv5                                         2m           649Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
kube-system: CPU=2210m Mem=536Mi
monitoring: CPU=2200m Mem=10992Mi
awx: CPU=1855m Mem=3552Mi
ingress-nginx: CPU=1000m Mem=1024Mi
logging: CPU=850m Mem=2944Mi
argocd: CPU=750m Mem=1664Mi
backup-gateway: CPU=700m Mem=1920Mi
velero: CPU=550m Mem=832Mi
kubernetes-dashboard: CPU=400m Mem=800Mi
cnpg-system: CPU=130m Mem=400Mi
```

---

## Network & Security

### PodDisruptionBudgets
```
NAMESPACE         NAME                                              MIN AVAILABLE   MAX UNAVAILABLE   ALLOWED DISRUPTIONS   AGE
argocd            argocd-application-controller                     1               N/A               0                     373d
argocd            argocd-applicationset-controller                  1               N/A               0                     373d
argocd            argocd-redis                                      1               N/A               0                     373d
argocd            argocd-repo-server                                1               N/A               1                     373d
argocd            argocd-server                                     1               N/A               1                     373d
awx               awx-postgres-pdb                                  1               N/A               0                     373d
awx               awx-task-pdb                                      1               N/A               0                     373d
awx               awx-web-pdb                                       1               N/A               0                     373d
backup-gateway    backup-gateway                                    1               N/A               1                     73d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     373d
kube-system       coredns-pdb                                       1               N/A               1                     373d
kube-system       metrics-server-pdb                                1               N/A               0                     81d
monitoring        monitoring-grafana                                1               N/A               1                     238d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     238d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     238d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     373d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   395d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               364d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 372d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                370d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 372d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 372d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net                              10.0.X.X   80, 443   375d
awx                    awx                    nginx   awx.example.net                                 10.0.X.X   80        374d
bentopdf               bentopdf               nginx   bentopdf.example.net                            10.0.X.X   80        371d
echo-server            echo-server            nginx   echo.example.net                                10.0.X.X   80        265d
gatus                  gatus                  nginx   nl-gatus.example.net                            10.0.X.X   80, 443   354d
kube-system            hubble-ui              nginx   nl-hubble.example.net                           10.0.X.X   80        359d
kubernetes-dashboard   kubernetes-dashboard   nginx   nl-k8s.example.net                              10.0.X.X   80        358d
monitoring             goldpinger             nginx   goldpinger.example.net                          10.0.X.X   80        363d
monitoring             grafana                nginx   grafana.example.net                             10.0.X.X   80        374d
monitoring             prometheus             nginx   nl-prometheus.example.net                       10.0.X.X   80        358d
monitoring             thanos-query           nginx   nl-thanos.example.net                           10.0.X.X   80        359d
pihole                 pihole-ingress         nginx   pihole.example.net                              10.0.X.X   80        376d
velero                 velero-ui              nginx   velero.example.net                              10.0.X.X   80        375d
well-known             well-known             nginx   status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   353d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   376d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   396d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   373d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   373d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   373d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   373d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   373d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   373d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   373d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   373d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 19 |
| Certificates | 24 |
| ServiceMonitors | 32 |
| CiliumNetworkPolicies | 5 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   61m          375d   false
weekly-backup   Enabled   0 3 * * 0   93s          375d   false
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
monitoring          	monitoring            	41      	2026-11-04 11:38:32.120581633 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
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
argocd                   Active   375d
awx                      Active   396d
backup-gateway           Active   73d
bentopdf                 Active   371d
cert-manager             Active   370d
cilium-secrets           Active   372d
cilium-spire             Active   372d
cnpg-system              Active   104d
default                  Active   397d
echo-server              Active   265d
external-secrets         Active   371d
gatus                    Active   354d
gitlab-agent-k8s-agent   Active   376d
ingress-nginx            Active   395d
kube-node-lease          Active   397d
kube-public              Active   397d
kube-system              Active   397d
kubernetes-dashboard     Active   358d
kyverno                  Active   76d
logging                  Active   370d
monitoring               Active   396d
nfs-provisioner          Active   395d
opentofu-ns              Active   395d
pihole                   Active   376d
production               Active   376d
reloader                 Active   82d
synology-csi             Active   373d
velero                   Active   375d
well-known               Active   353d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           375d
argocd                   argocd-notifications-controller                   1/1     1            1           266d
argocd                   argocd-redis                                      1/1     1            1           375d
argocd                   argocd-repo-server                                2/2     2            2           375d
argocd                   argocd-server                                     2/2     2            2           375d
awx                      awx-operator-controller-manager                   1/1     1            1           396d
awx                      my-awx-task                                       1/1     1            1           396d
awx                      my-awx-web                                        1/1     1            1           396d
backup-gateway           backup-gateway                                    2/2     2            2           73d
bentopdf                 bentopdf                                          1/1     1            1           371d
cert-manager             cert-manager                                      1/1     1            1           370d
cert-manager             cert-manager-cainjector                           1/1     1            1           370d
cert-manager             cert-manager-webhook                              1/1     1            1           370d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           104d
echo-server              echo-server                                       1/1     1            1           265d
external-secrets         external-secrets                                  1/1     1            1           371d
external-secrets         external-secrets-cert-controller                  1/1     1            1           371d
external-secrets         external-secrets-webhook                          1/1     1            1           371d
gatus                    gatus                                             1/1     1            1           354d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           376d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           395d
kube-system              cilium-operator                                   1/1     1            1           372d
kube-system              clustermesh-apiserver                             1/1     1            1           364d
kube-system              coredns                                           2/2     2            2           397d
kube-system              hubble-relay                                      1/1     1            1           372d
kube-system              hubble-ui                                         1/1     1            1           372d
kube-system              metrics-server                                    1/1     1            1           81d
kube-system              tetragon-operator                                 1/1     1            1           351d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           358d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           358d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           358d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           358d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           358d
kyverno                  kyverno-admission-controller                      1/1     1            1           76d
kyverno                  kyverno-reports-controller                        1/1     1            1           76d
monitoring               bgpalerter                                        1/1     1            1           356d
monitoring               monitoring-grafana                                2/2     2            2           238d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           238d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           238d
monitoring               snmp-exporter                                     1/1     1            1           358d
monitoring               thanos-query                                      2/2     2            2           359d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           395d
pihole                   pihole                                            1/1     1            1           371d
reloader                 reloader-reloader                                 1/1     1            1           82d
velero                   velero                                            1/1     1            1           375d
velero                   velero-ui                                         0/1     1            0           375d
well-known               well-known                                        1/1     1            1           353d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     375d
awx            my-awx-postgres-15                                     1/1     396d
cilium-spire   spire-server                                           1/1     372d
logging        loki                                                   1/1     351d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     238d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     238d
monitoring     thanos-compactor                                       1/1     81d
monitoring     thanos-store                                           2/2     359d
synology-csi   synology-csi-controller                                1/1     373d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           5         5         5       5            5           <none>                   372d
kube-system    cilium                                7         7         5       7            5           kubernetes.io/os=linux   372d
kube-system    cilium-envoy                          7         7         5       7            5           kubernetes.io/os=linux   372d
kube-system    kube-proxy                            7         7         5       7            5           kubernetes.io/os=linux   111d
kube-system    tetragon                              5         5         5       5            5           <none>                   351d
logging        loki-canary                           3         3         3       3            3           <none>                   359d
logging        promtail                              5         5         5       5            5           <none>                   370d
monitoring     goldpinger                            5         5         5       5            5           <none>                   363d
monitoring     monitoring-prometheus-node-exporter   5         5         5       5            5           kubernetes.io/os=linux   238d
synology-csi   synology-csi-node                     7         7         5       7            5           <none>                   373d
velero         node-agent                            3         3         3       3            3           <none>                   130d
```

---

*Full cluster context dump - v3.1.0*
