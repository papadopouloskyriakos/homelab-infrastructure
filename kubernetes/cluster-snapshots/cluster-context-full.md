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

**Generated:** 2027-01-02 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | CRITICAL | ⚠️ |
| Unhealthy Pods | 9 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 6007 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.36.8 |
| CNI | Cilium 1.20.5 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 175 |

### Node Details (with Taints & Labels)

#### nlk8s-ctrl01
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 8002628Ki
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
- **CPU:** 8 | **Memory:** 10053328Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
```
cilium-spire             spire-agent-hrngt                                                 1/1   Terminating        20 (89d ago)      138d
cilium-spire             spire-agent-zqpt4                                                 1/1   Terminating        288 (89d ago)     138d
kube-system              cilium-c8kqc                                                      1/1   Terminating        12 (89d ago)      138d
kube-system              cilium-envoy-brdkr                                                1/1   Terminating        10 (89d ago)      138d
kube-system              cilium-envoy-dzx97                                                1/1   Terminating        12 (89d ago)      138d
kube-system              cilium-g5h5t                                                      1/1   Terminating        10 (89d ago)      138d
kube-system              cilium-operator-67dd6bd4b-zgxvr                                   0/1   CrashLoopBackOff   83 (6s ago)       17d
monitoring               meshsat-status-heartbeat-29978600-mwm42                           0/1   Error              0                 39h
monitoring               meshsat-status-heartbeat-29979755-r4z68                           0/1   Unknown            0                 20h
```

#### Unhealthy Pod Details

**cilium-spire/spire-agent-hrngt:**
```
Events:
  Type     Reason           Age   From          Message
  ----     ------           ----  ----          -------
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-ports/host-ports-none fail: validation error: Use of host ports is disallowed. The fields spec.containers[*].ports[*].hostPort , spec.initContainers[*].ports[*].hostPort, and spec.ephemeralContainers[*].ports[*].hostPort must either be unset or set to `0`. rule host-ports-none failed at path /spec/containers/0/ports/0/hostPort/
  Warning  PolicyViolation  60m   kyverno-scan  policy restrict-volume-types/restricted-volumes fail: Only the following types of volumes may be used: configMap, csi, downwardAPI, emptyDir, ephemeral, image, persistentVolumeClaim, projected, and secret.
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-path/host-path fail: validation error: HostPath volumes are forbidden. The field spec.volumes[*].hostPath must be unset. rule host-path failed at path /spec/volumes/2/hostPath/
  Warning  PolicyViolation  60m   kyverno-scan  policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/initContainers/0/securityContext/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/initContainers/0/securityContext/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
  Warning  PolicyViolation  60m   kyverno-scan  policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/initContainers/0/securityContext/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-namespaces/host-namespaces fail: validation error: Sharing the host namespaces is disallowed. The fields spec.hostNetwork, spec.hostIPC, and spec.hostPID must be unset or set to `false`. rule host-namespaces failed at path /spec/hostNetwork/
```

**cilium-spire/spire-agent-zqpt4:**
```
Events:
  Type     Reason           Age   From          Message
  ----     ------           ----  ----          -------
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/initContainers/0/securityContext/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
  Warning  PolicyViolation  60m   kyverno-scan  policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/initContainers/0/securityContext/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-namespaces/host-namespaces fail: validation error: Sharing the host namespaces is disallowed. The fields spec.hostNetwork, spec.hostIPC, and spec.hostPID must be unset or set to `false`. rule host-namespaces failed at path /spec/hostNetwork/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-ports/host-ports-none fail: validation error: Use of host ports is disallowed. The fields spec.containers[*].ports[*].hostPort , spec.initContainers[*].ports[*].hostPort, and spec.ephemeralContainers[*].ports[*].hostPort must either be unset or set to `0`. rule host-ports-none failed at path /spec/containers/0/ports/0/hostPort/
  Warning  PolicyViolation  60m   kyverno-scan  policy restrict-volume-types/restricted-volumes fail: Only the following types of volumes may be used: configMap, csi, downwardAPI, emptyDir, ephemeral, image, persistentVolumeClaim, projected, and secret.
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-path/host-path fail: validation error: HostPath volumes are forbidden. The field spec.volumes[*].hostPath must be unset. rule host-path failed at path /spec/volumes/2/hostPath/
  Warning  PolicyViolation  60m   kyverno-scan  policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/initContainers/0/securityContext/
```

**kube-system/cilium-c8kqc:**
```
Events:
  Type     Reason           Age   From          Message
  ----     ------           ----  ----          -------
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-capabilities/adding-capabilities fail: Any capabilities added beyond the allowed list (AUDIT_WRITE, CHOWN, DAC_OVERRIDE, FOWNER, FSETID, KILL, MKNOD, NET_BIND_SERVICE, SETFCAP, SETGID, SETPCAP, SETUID, SYS_CHROOT) are disallowed.
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-privileged-containers/privileged-containers fail: validation error: Privileged mode is disallowed. The fields spec.containers[*].securityContext.privileged and spec.initContainers[*].securityContext.privileged must be unset or set to `false`. rule privileged-containers failed at path /spec/initContainers/3/securityContext/privileged/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-ports/host-ports-none fail: validation error: Use of host ports is disallowed. The fields spec.containers[*].ports[*].hostPort , spec.initContainers[*].ports[*].hostPort, and spec.ephemeralContainers[*].ports[*].hostPort must either be unset or set to `0`. rule host-ports-none failed at path /spec/containers/0/ports/0/hostPort/
  Warning  PolicyViolation  60m   kyverno-scan  policy restrict-volume-types/restricted-volumes fail: Only the following types of volumes may be used: configMap, csi, downwardAPI, emptyDir, ephemeral, image, persistentVolumeClaim, projected, and secret.
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-path/host-path fail: validation error: HostPath volumes are forbidden. The field spec.volumes[*].hostPath must be unset. rule host-path failed at path /spec/volumes/1/hostPath/
  Warning  PolicyViolation  60m   kyverno-scan  policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/initContainers/0/securityContext/runAsNonRoot/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/initContainers/0/securityContext/allowPrivilegeEscalation/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
```

**kube-system/cilium-envoy-brdkr:**
```
Events:
  Type     Reason           Age   From          Message
  ----     ------           ----  ----          -------
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-ports/host-ports-none fail: validation error: Use of host ports is disallowed. The fields spec.containers[*].ports[*].hostPort , spec.initContainers[*].ports[*].hostPort, and spec.ephemeralContainers[*].ports[*].hostPort must either be unset or set to `0`. rule host-ports-none failed at path /spec/containers/0/ports/0/hostPort/
  Warning  PolicyViolation  60m   kyverno-scan  policy restrict-volume-types/restricted-volumes fail: Only the following types of volumes may be used: configMap, csi, downwardAPI, emptyDir, ephemeral, image, persistentVolumeClaim, projected, and secret.
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-path/host-path fail: validation error: HostPath volumes are forbidden. The field spec.volumes[*].hostPath must be unset. rule host-path failed at path /spec/volumes/0/hostPath/
  Warning  PolicyViolation  60m   kyverno-scan  policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/runAsNonRoot/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/allowPrivilegeEscalation/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-capabilities-strict/adding-capabilities-strict fail: validation failure: Any capabilities added other than NET_BIND_SERVICE are disallowed.
  Warning  PolicyViolation  60m   kyverno-scan  policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/seccompProfile/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-selinux/selinux-type fail: validation error: Setting the SELinux type is restricted. The fields spec.securityContext.seLinuxOptions.type, spec.containers[*].securityContext.seLinuxOptions.type, , spec.initContainers[*].securityContext.seLinuxOptions, and spec.ephemeralContainers[*].securityContext.seLinuxOptions.type must either be unset or set to one of the allowed values (container_t, container_init_t, or container_kvm_t). rule selinux-type failed at path /spec/containers/0/securityContext/seLinuxOptions/type/
```

**kube-system/cilium-envoy-dzx97:**
```
Events:
  Type     Reason           Age   From          Message
  ----     ------           ----  ----          -------
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-namespaces/host-namespaces fail: validation error: Sharing the host namespaces is disallowed. The fields spec.hostNetwork, spec.hostIPC, and spec.hostPID must be unset or set to `false`. rule host-namespaces failed at path /spec/hostNetwork/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-capabilities/adding-capabilities fail: Any capabilities added beyond the allowed list (AUDIT_WRITE, CHOWN, DAC_OVERRIDE, FOWNER, FSETID, KILL, MKNOD, NET_BIND_SERVICE, SETFCAP, SETGID, SETPCAP, SETUID, SYS_CHROOT) are disallowed.
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-ports/host-ports-none fail: validation error: Use of host ports is disallowed. The fields spec.containers[*].ports[*].hostPort , spec.initContainers[*].ports[*].hostPort, and spec.ephemeralContainers[*].ports[*].hostPort must either be unset or set to `0`. rule host-ports-none failed at path /spec/containers/0/ports/0/hostPort/
  Warning  PolicyViolation  60m   kyverno-scan  policy restrict-volume-types/restricted-volumes fail: Only the following types of volumes may be used: configMap, csi, downwardAPI, emptyDir, ephemeral, image, persistentVolumeClaim, projected, and secret.
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-host-path/host-path fail: validation error: HostPath volumes are forbidden. The field spec.volumes[*].hostPath must be unset. rule host-path failed at path /spec/volumes/0/hostPath/
  Warning  PolicyViolation  60m   kyverno-scan  policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/runAsNonRoot/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/allowPrivilegeEscalation/
  Warning  PolicyViolation  60m   kyverno-scan  policy disallow-capabilities-strict/adding-capabilities-strict fail: validation failure: Any capabilities added other than NET_BIND_SERVICE are disallowed.
```

### High Restart Pods (>3 restarts)
- argocd/argocd-application-controller-0: 250 restarts
- argocd/argocd-repo-server-7dfc645f84-hqhdh: 76 restarts
- argocd/argocd-repo-server-7dfc645f84-xklbn: 5 restarts
- argocd/argocd-server-64dd47d8bf-ntq7c: 36 restarts
- awx/awx-operator-controller-manager-6ffdf98f6-8jv8s: 498 restarts
- awx/my-awx-task-756d768868-bslc2: 11 restarts
- awx/my-awx-web-f9c4bb98d-wcn4j: 10 restarts
- backup-gateway/backup-gateway-55f78944f6-chbwm: 8 restarts
- cert-manager/cert-manager-75944f484-k8x88: 89 restarts
- cert-manager/cert-manager-cainjector-74f994b988-shnfp: 105 restarts
- cert-manager/cert-manager-webhook-76ccbc5994-whqc8: 5 restarts
- cilium-spire/spire-agent-bf7g7: 283 restarts
- cilium-spire/spire-agent-hpld8: 280 restarts
- cilium-spire/spire-agent-hrngt: 20 restarts
- cilium-spire/spire-agent-xk8cl: 281 restarts
- cilium-spire/spire-agent-zqpt4: 288 restarts
- cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-wzdfh: 326 restarts
- cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-zl8gc: 339 restarts
- echo-server/echo-server-7b46895b56-bzhct: 25 restarts
- external-secrets/external-secrets-cert-controller-7b5c8c9659-z4lhs: 5 restarts
- external-secrets/external-secrets-webhook-57bfc8987-qw62w: 5 restarts
- ingress-nginx/ingress-nginx-controller-8445475547-qjwpd: 5 restarts
- kube-system/cilium-c8kqc: 12 restarts
- kube-system/cilium-envoy-brdkr: 10 restarts
- kube-system/cilium-envoy-dzx97: 12 restarts
- kube-system/cilium-g5h5t: 10 restarts
- kube-system/cilium-operator-67dd6bd4b-zgxvr: 83 restarts
- kube-system/clustermesh-apiserver-f5d5d696d-ck7jn: 31 restarts
- kube-system/coredns-589f44dc88-t2hc7: 5 restarts
- kube-system/etcd-nlk8s-ctrl01: 7 restarts
- kube-system/etcd-nlk8s-ctrl02: 11 restarts
- kube-system/etcd-nlk8s-ctrl03: 77 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 5 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 18 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 4 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 58 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 20 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 52 restarts
- kube-system/kube-proxy-7jvns: 12 restarts
- kube-system/kube-proxy-jvln5: 6 restarts
- kube-system/kube-proxy-sg86x: 8 restarts
- kube-system/kube-proxy-xhgkv: 6 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 58 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 12 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 53 restarts
- kube-system/metrics-server-7f76dc54d5-gvlpm: 6 restarts
- kube-system/tetragon-5gk99: 11 restarts
- kube-system/tetragon-75hdg: 32 restarts
- kube-system/tetragon-878gv: 9 restarts
- kube-system/tetragon-jz2b6: 22 restarts
- kube-system/tetragon-mdsn9: 44 restarts
- kube-system/tetragon-tbcc7: 12 restarts
- kube-system/tetragon-vbs6v: 28 restarts
- kubernetes-dashboard/kubernetes-dashboard-auth-8f5d95bd5-fxp2n: 5 restarts
- kubernetes-dashboard/kubernetes-dashboard-metrics-scraper-7685fd8b77-lvn4g: 5 restarts
- kyverno/kyverno-admission-controller-584d7f7684-6k9gg: 430 restarts
- kyverno/kyverno-reports-controller-7bbf4b866b-rq8pt: 442 restarts
- logging/loki-0: 24 restarts
- logging/loki-canary-bbplf: 14 restarts
- logging/loki-canary-n69w2: 4 restarts
- logging/loki-canary-xbmzr: 9 restarts
- logging/loki-canary-zhxrk: 4 restarts
- logging/promtail-5jr9j: 7 restarts
- logging/promtail-94tkz: 4 restarts
- logging/promtail-br4rf: 10 restarts
- logging/promtail-hp5sc: 14 restarts
- logging/promtail-lphvc: 4 restarts
- logging/promtail-m2gzm: 13 restarts
- logging/promtail-ng69s: 17 restarts
- monitoring/bgpalerter-94d68668-rtql6: 8 restarts
- monitoring/goldpinger-fjpnh: 13 restarts
- monitoring/goldpinger-gb4mq: 30 restarts
- monitoring/goldpinger-rb96x: 11 restarts
- monitoring/goldpinger-scljk: 7 restarts
- monitoring/goldpinger-t8x65: 12 restarts
- monitoring/monitoring-grafana-7d6c5795b8-6cvtn: 49 restarts
- monitoring/monitoring-grafana-7d6c5795b8-vbrmn: 47 restarts
- monitoring/monitoring-kube-prometheus-operator-67d8d4c647-dhmmb: 51 restarts
- monitoring/monitoring-kube-state-metrics-75f9fff55b-prwns: 281 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 187 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 26 restarts
- monitoring/monitoring-prometheus-node-exporter-88hp8: 13 restarts
- monitoring/monitoring-prometheus-node-exporter-8bq88: 10 restarts
- monitoring/monitoring-prometheus-node-exporter-vgp6b: 10 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 48 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-0: 5 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-1: 157 restarts
- monitoring/thanos-compactor-0: 5 restarts
- monitoring/thanos-query-5f9b54bf4-cjxr2: 5 restarts
- monitoring/thanos-store-1: 6 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-75b84759cfvtflq: 502 restarts
- reloader/reloader-reloader-59cd5bfbd4-kndb5: 5 restarts
- synology-csi/synology-csi-controller-0: 4 restarts
- synology-csi/synology-csi-node-4nxcz: 10 restarts
- synology-csi/synology-csi-node-kxrjb: 29 restarts
- synology-csi/synology-csi-node-l72f8: 11 restarts
- synology-csi/synology-csi-node-mrqzg: 24 restarts
- synology-csi/synology-csi-node-ptwb8: 12 restarts
- synology-csi/synology-csi-node-sfdmg: 22 restarts
- synology-csi/synology-csi-node-zch7n: 47 restarts
- velero/node-agent-54dn2: 10 restarts
- velero/node-agent-sm5xl: 7 restarts
- velero/velero-f7fc5f448-4tcfl: 5 restarts
- well-known/well-known-7b9498f5f5-sf659: 5 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE                LAST SEEN   TYPE      REASON            OBJECT                                                                  MESSAGE
default                  59m         Warning   PolicyViolation   clusterpolicy/restrict-seccomp-strict                                   ReplicaSet kube-system/coredns-674b8bbfcf: [autogen-check-seccomp-strict] fail; validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule autogen-check-seccomp-strict[0] failed at path /spec/template/spec/securityContext/seccompProfile/ rule autogen-check-seccomp-strict[1] failed at path /spec/template/spec/containers/0/securityContext/seccompProfile/
default                  60m         Warning   PolicyViolation   clusterpolicy/restrict-seccomp-strict                                   ReplicaSet awx/my-awx-task-78dd49dffc: [autogen-check-seccomp-strict] fail; validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule autogen-check-seccomp-strict[0] failed at path /spec/template/spec/securityContext/seccompProfile/ rule autogen-check-seccomp-strict[1] failed at path /spec/template/spec/initContainers/0/securityContext/
awx                      60m         Warning   PolicyViolation   pod/automation-job-49345-vt762                                          policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
awx                      60m         Warning   PolicyViolation   pod/automation-job-49345-vt762                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      60m         Warning   PolicyViolation   pod/automation-job-49345-vt762                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      59m         Warning   PolicyViolation   pod/automation-job-49345-vt762                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      59m         Warning   PolicyViolation   pod/automation-job-49345-vt762                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      59m         Warning   PolicyViolation   pod/automation-job-49345-vt762                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      59m         Warning   PolicyViolation   pod/automation-job-49345-vt762                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      53m         Warning   PolicyViolation   pod/automation-job-49347-4hq5g                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      53m         Warning   PolicyViolation   pod/automation-job-49347-4hq5g                                          policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
awx                      53m         Warning   PolicyViolation   pod/automation-job-49347-4hq5g                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      53m         Warning   PolicyViolation   pod/automation-job-49347-4hq5g                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      53m         Warning   PolicyViolation   pod/automation-job-49347-4hq5g                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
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
1/- **Deployment: velero-ui** (1) → Svc:velero-ui (NodePort) → Ingress:velero.example.net

**Secrets:**
- ExternalSecret: velero-repo-credentials (SecretSynced)
- ExternalSecret: velero-s3-credentials (SecretSynced)
- ExternalSecret: velero-ui-auth (SecretSynced)

### Namespace: `well-known`

1/- **Deployment: well-known** (1) → Svc:well-known (ClusterIP) → Ingress:status.example.net


---

## Resource Analysis

### Node Utilization
```
NAME                 CPU(cores)   CPU(%)      MEMORY(bytes)   MEMORY(%)   
nlk8s-ctrl01   631m         15%         3621Mi          46%         
nlk8s-ctrl03   1553m        38%         3777Mi          48%         
nlk8s-node02    4679m        58%         8260Mi          84%         
nlk8s-node03    3553m        44%         8273Mi          84%         
nlk8s-node04    760m         9%          5612Mi          57%         
nlk8s-node01    <unknown>    <unknown>   <unknown>       <unknown>   
nlk8s-ctrl02   <unknown>    <unknown>   <unknown>       <unknown>   
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                1482m        3645Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                1466m        3590Mi          
kube-system              cilium-7z44s                                                      742m         248Mi           
awx                      my-awx-web-f9c4bb98d-wcn4j                                        695m         1518Mi          
backup-gateway           backup-gateway-55f78944f6-sgmvd                                   623m         1341Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 615m         2243Mi          
kube-system              cilium-nwwfq                                                      414m         272Mi           
kube-system              tetragon-tbcc7                                                    352m         183Mi           
kube-system              etcd-nlk8s-ctrl03                                           350m         176Mi           
kube-system              tetragon-5gk99                                                    296m         215Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                1482m        3645Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                1466m        3590Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 615m         2243Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 197m         1826Mi          
awx                      my-awx-web-f9c4bb98d-wcn4j                                        695m         1518Mi          
awx                      my-awx-task-756d768868-bslc2                                      104m         1451Mi          
backup-gateway           backup-gateway-55f78944f6-sgmvd                                   623m         1341Mi          
logging                  loki-0                                                            63m          1024Mi          
monitoring               bgpalerter-94d68668-rtql6                                         4m           774Mi           
monitoring               monitoring-grafana-7d6c5795b8-vbrmn                               11m          691Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
kube-system: CPU=2210m Mem=536Mi
monitoring: CPU=2190m Mem=10976Mi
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
argocd            argocd-application-controller                     1               N/A               0                     400d
argocd            argocd-applicationset-controller                  1               N/A               0                     400d
argocd            argocd-redis                                      1               N/A               0                     400d
argocd            argocd-repo-server                                1               N/A               1                     400d
argocd            argocd-server                                     1               N/A               1                     400d
awx               awx-postgres-pdb                                  1               N/A               0                     400d
awx               awx-task-pdb                                      1               N/A               0                     400d
awx               awx-web-pdb                                       1               N/A               0                     400d
backup-gateway    backup-gateway                                    1               N/A               1                     100d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     400d
kube-system       coredns-pdb                                       1               N/A               1                     400d
kube-system       metrics-server-pdb                                1               N/A               0                     108d
monitoring        monitoring-grafana                                1               N/A               1                     265d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     265d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     265d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     400d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   422d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               391d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 399d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                397d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 399d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 399d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net                              10.0.X.X   80, 443   402d
awx                    awx                    nginx   awx.example.net                                 10.0.X.X   80        401d
bentopdf               bentopdf               nginx   bentopdf.example.net                            10.0.X.X   80        398d
echo-server            echo-server            nginx   echo.example.net                                10.0.X.X   80        292d
gatus                  gatus                  nginx   nl-gatus.example.net                            10.0.X.X   80, 443   381d
kube-system            hubble-ui              nginx   nl-hubble.example.net                           10.0.X.X   80        386d
kubernetes-dashboard   kubernetes-dashboard   nginx   nl-k8s.example.net                              10.0.X.X   80        385d
monitoring             goldpinger             nginx   goldpinger.example.net                          10.0.X.X   80        390d
monitoring             grafana                nginx   grafana.example.net                             10.0.X.X   80        401d
monitoring             prometheus             nginx   nl-prometheus.example.net                       10.0.X.X   80        385d
monitoring             thanos-query           nginx   nl-thanos.example.net                           10.0.X.X   80        386d
pihole                 pihole-ingress         nginx   pihole.example.net                              10.0.X.X   80        403d
velero                 velero-ui              nginx   velero.example.net                              10.0.X.X   80        402d
well-known             well-known             nginx   status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   380d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   403d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   423d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   400d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   400d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   400d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   400d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   400d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   400d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   400d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   400d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 20 |
| Certificates | 23 |
| ServiceMonitors | 32 |
| CiliumNetworkPolicies | 5 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   63m          402d   false
weekly-backup   Enabled   0 3 * * 0   6d           402d   false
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
cilium              	kube-system           	24      	2026-12-16 02:37:25.750193694 +0000 UTC	deployed	cilium-1.20.5                         	1.20.5     
cnpg                	cnpg-system           	1       	2026-08-23 18:35:22.841169369 +0000 UTC	deployed	cloudnative-pg-0.29.0                 	1.30.0     
external-secrets    	external-secrets      	3       	2026-08-16 19:44:17.756739716 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	17      	2026-09-26 07:25:33.516214415 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	8       	2026-08-16 19:44:19.392287363 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
kyverno             	kyverno               	1       	2026-09-20 11:39:18.941723567 +0000 UTC	deployed	kyverno-3.9.1                         	v1.19.1    
kyverno-policies    	kyverno               	1       	2026-09-20 11:39:56.894631411 +0000 UTC	deployed	kyverno-policies-3.9.1                	v1.19.1    
loki                	logging               	18      	2026-09-25 01:35:16.010887664 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
metrics-server      	kube-system           	1       	2026-09-15 13:27:45.896794695 +0000 UTC	deployed	metrics-server-3.14.0                 	0.9.0      
monitoring          	monitoring            	43      	2026-12-30 11:28:33.480851225 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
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
argocd                   Active   402d
awx                      Active   423d
backup-gateway           Active   100d
bentopdf                 Active   398d
cert-manager             Active   397d
cilium-secrets           Active   399d
cilium-spire             Active   399d
cnpg-system              Active   131d
default                  Active   424d
echo-server              Active   292d
external-secrets         Active   398d
gatus                    Active   381d
gitlab-agent-k8s-agent   Active   403d
ingress-nginx            Active   422d
kube-node-lease          Active   424d
kube-public              Active   424d
kube-system              Active   424d
kubernetes-dashboard     Active   385d
kyverno                  Active   103d
logging                  Active   397d
monitoring               Active   423d
nfs-provisioner          Active   422d
opentofu-ns              Active   422d
pihole                   Active   403d
production               Active   403d
reloader                 Active   109d
synology-csi             Active   400d
velero                   Active   402d
well-known               Active   380d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           402d
argocd                   argocd-notifications-controller                   1/1     1            1           293d
argocd                   argocd-redis                                      1/1     1            1           402d
argocd                   argocd-repo-server                                2/2     2            2           402d
argocd                   argocd-server                                     2/2     2            2           402d
awx                      awx-operator-controller-manager                   1/1     1            1           423d
awx                      my-awx-task                                       1/1     1            1           423d
awx                      my-awx-web                                        1/1     1            1           423d
backup-gateway           backup-gateway                                    2/2     2            2           100d
bentopdf                 bentopdf                                          1/1     1            1           398d
cert-manager             cert-manager                                      1/1     1            1           397d
cert-manager             cert-manager-cainjector                           1/1     1            1           397d
cert-manager             cert-manager-webhook                              1/1     1            1           397d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           131d
echo-server              echo-server                                       1/1     1            1           292d
external-secrets         external-secrets                                  1/1     1            1           398d
external-secrets         external-secrets-cert-controller                  1/1     1            1           398d
external-secrets         external-secrets-webhook                          1/1     1            1           398d
gatus                    gatus                                             1/1     1            1           381d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           403d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           422d
kube-system              cilium-operator                                   1/1     1            1           399d
kube-system              clustermesh-apiserver                             1/1     1            1           391d
kube-system              coredns                                           2/2     2            2           424d
kube-system              hubble-relay                                      1/1     1            1           399d
kube-system              hubble-ui                                         1/1     1            1           399d
kube-system              metrics-server                                    1/1     1            1           108d
kube-system              tetragon-operator                                 1/1     1            1           378d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           385d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           385d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           385d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           385d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           385d
kyverno                  kyverno-admission-controller                      1/1     1            1           103d
kyverno                  kyverno-reports-controller                        1/1     1            1           103d
monitoring               bgpalerter                                        1/1     1            1           383d
monitoring               monitoring-grafana                                2/2     2            2           265d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           265d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           265d
monitoring               snmp-exporter                                     1/1     1            1           385d
monitoring               thanos-query                                      2/2     2            2           386d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           422d
pihole                   pihole                                            1/1     1            1           398d
reloader                 reloader-reloader                                 1/1     1            1           109d
velero                   velero                                            1/1     1            1           402d
velero                   velero-ui                                         1/1     1            1           402d
well-known               well-known                                        1/1     1            1           380d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     402d
awx            my-awx-postgres-15                                     1/1     423d
cilium-spire   spire-server                                           1/1     399d
logging        loki                                                   1/1     378d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     265d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     265d
monitoring     thanos-compactor                                       1/1     108d
monitoring     thanos-store                                           2/2     386d
synology-csi   synology-csi-controller                                1/1     400d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           5         5         5       2            5           <none>                   399d
kube-system    cilium                                7         7         5       5            5           kubernetes.io/os=linux   399d
kube-system    cilium-envoy                          7         7         5       5            5           kubernetes.io/os=linux   399d
kube-system    kube-proxy                            7         7         5       7            5           kubernetes.io/os=linux   138d
kube-system    tetragon                              5         5         5       5            5           <none>                   378d
logging        loki-canary                           3         3         3       3            3           <none>                   386d
logging        promtail                              5         5         5       5            5           <none>                   397d
monitoring     goldpinger                            5         5         5       5            5           <none>                   390d
monitoring     monitoring-prometheus-node-exporter   5         5         5       5            5           kubernetes.io/os=linux   265d
synology-csi   synology-csi-node                     7         7         5       7            5           <none>                   400d
velero         node-agent                            3         3         3       3            3           <none>                   157d
```

---

*Full cluster context dump - v3.1.0*
