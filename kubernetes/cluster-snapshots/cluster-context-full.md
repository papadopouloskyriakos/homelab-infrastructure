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

**Generated:** 2026-09-19 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | CRITICAL | ⚠️ |
| Unhealthy Pods | 16 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 9361 | ⚠️ |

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
- **CPU:** 4 | **Memory:** 8002696Ki
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-ctrl02
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 8092Mi
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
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
- **Status:** True
- **CPU:** 8 | **Memory:** 10054388Ki
- **Taints:** node.kubernetes.io/unschedulable=:NoSchedule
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
- **CPU:** 8 | **Memory:** 10053376Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
```
kube-system              kube-proxy-qn8md                                                  0/1   CrashLoopBackOff    7172 (3m51s ago)   33d
monitoring               meshsat-status-heartbeat-29829069-m8s46                           0/1   Error               0                  11h
monitoring               meshsat-status-heartbeat-29829070-2jvgv                           0/1   Error               0                  11h
monitoring               meshsat-status-heartbeat-29829071-rdsc7                           0/1   Error               0                  11h
monitoring               meshsat-status-heartbeat-29829781-559nr                           0/1   ContainerCreating   0                  0s
seaweedfs                seaweedfs-filer-0                                                 0/1   Pending             0                  87m
seaweedfs                seaweedfs-read-canary-29829623-2gd2r                              0/1   Error               0                  147m
seaweedfs                seaweedfs-read-canary-29829623-97727                              0/1   Error               0                  158m
velero                   awx-default-kopia-maintain-job-1789786008141-n2kbf                0/1   Error               0                  14m
velero                   awx-default-kopia-maintain-job-1789786313176-nhdhr                0/1   Error               0                  9m7s
velero                   awx-default-kopia-maintain-job-1789786608143-944t2                0/1   Error               0                  4m12s
velero                   monitoring-default-kopia-maintain-job-1789786012170-4vvjl         0/1   Error               0                  14m
velero                   monitoring-default-kopia-maintain-job-1789786318207-fp47g         0/1   Error               0                  9m2s
velero                   monitoring-default-kopia-maintain-job-1789786613180-rcqm9         0/1   Error               0                  4m7s
velero                   pihole-default-kopia-maintain-job-1789786016204-2fx62             0/1   Error               0                  14m
velero                   pihole-default-kopia-maintain-job-1789786308142-wkc86             0/1   Error               0                  9m12s
velero                   pihole-default-kopia-maintain-job-1789786618211-mvlnd             0/1   Error               0                  4m2s
```

#### Unhealthy Pod Details

**kube-system/kube-proxy-qn8md:**
```
Events:
  Type     Reason          Age                   From     Message
  ----     ------          ----                  ----     -------
  Normal   SandboxChanged  86m                   kubelet  Pod sandbox changed, it will be killed and re-created.
  Normal   Started         64m (x9 over 86m)     kubelet  spec.containers{kube-proxy}: Container started
  Normal   Created         59m (x10 over 86m)    kubelet  spec.containers{kube-proxy}: Container created
  Normal   Pulled          3m51s (x21 over 86m)  kubelet  spec.containers{kube-proxy}: Container image "registry.k8s.io/kube-proxy:v1.36.3" already present on machine and can be accessed by the pod
  Warning  BackOff         9s (x77 over 85m)     kubelet  spec.containers{kube-proxy}: Back-off restarting failed container kube-proxy in pod kube-proxy-qn8md_kube-system(70ae08f5-7949-459c-9670-ac69c6b03a55)
```

**monitoring/meshsat-status-heartbeat-29829069-m8s46:**
```
Events:                      <none>
```

**monitoring/meshsat-status-heartbeat-29829070-2jvgv:**
```
Events:                      <none>
```

**monitoring/meshsat-status-heartbeat-29829071-rdsc7:**
```
Events:                      <none>
```

**monitoring/meshsat-status-heartbeat-29829781-559nr:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  0s    default-scheduler  Successfully assigned monitoring/meshsat-status-heartbeat-29829781-559nr to nlk8s-node02
```

### High Restart Pods (>3 restarts)
- awx/awx-operator-controller-manager-6ffdf98f6-x8jtt: 8 restarts
- awx/my-awx-task-756d768868-bslc2: 6 restarts
- cilium-spire/spire-agent-2xj9z: 258 restarts
- cilium-spire/spire-agent-bf7g7: 262 restarts
- cilium-spire/spire-agent-hpld8: 259 restarts
- cilium-spire/spire-agent-hrngt: 5 restarts
- cilium-spire/spire-agent-sm9xs: 259 restarts
- cilium-spire/spire-agent-xk8cl: 258 restarts
- cilium-spire/spire-agent-zqpt4: 264 restarts
- cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-zl8gc: 5 restarts
- kube-system/cilium-c8kqc: 5 restarts
- kube-system/cilium-envoy-brdkr: 4 restarts
- kube-system/cilium-envoy-dzx97: 5 restarts
- kube-system/cilium-g5h5t: 4 restarts
- kube-system/cilium-operator-84c4fb58c7-jlhkp: 10 restarts
- kube-system/etcd-nlk8s-ctrl02: 5 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 9 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 11 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 5 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 6 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 7 restarts
- kube-system/kube-proxy-7jvns: 5 restarts
- kube-system/kube-proxy-qn8md: 7172 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 4 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 4 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 8 restarts
- kube-system/tetragon-5gk99: 9 restarts
- kube-system/tetragon-75hdg: 18 restarts
- kube-system/tetragon-878gv: 8 restarts
- kube-system/tetragon-jz2b6: 10 restarts
- kube-system/tetragon-mdsn9: 35 restarts
- kube-system/tetragon-tbcc7: 10 restarts
- kube-system/tetragon-vbs6v: 16 restarts
- logging/loki-canary-bbplf: 7 restarts
- logging/promtail-5jr9j: 6 restarts
- logging/promtail-br4rf: 4 restarts
- logging/promtail-hp5sc: 8 restarts
- logging/promtail-m2gzm: 7 restarts
- logging/promtail-ng69s: 10 restarts
- monitoring/bgpalerter-789f984488-cwmbg: 5 restarts
- monitoring/goldpinger-fjpnh: 4 restarts
- monitoring/goldpinger-rb96x: 5 restarts
- monitoring/goldpinger-t8x65: 5 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 180 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 10 restarts
- monitoring/monitoring-prometheus-node-exporter-88hp8: 7 restarts
- monitoring/monitoring-prometheus-node-exporter-8bq88: 4 restarts
- monitoring/monitoring-prometheus-node-exporter-vgp6b: 4 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 47 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-0: 4 restarts
- synology-csi/synology-csi-node-4nxcz: 8 restarts
- synology-csi/synology-csi-node-kxrjb: 17 restarts
- synology-csi/synology-csi-node-l72f8: 9 restarts
- synology-csi/synology-csi-node-mrqzg: 10 restarts
- synology-csi/synology-csi-node-ptwb8: 10 restarts
- synology-csi/synology-csi-node-sfdmg: 10 restarts
- synology-csi/synology-csi-node-zch7n: 35 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE      LAST SEEN   TYPE      REASON                 OBJECT                                                    MESSAGE
seaweedfs      14m         Warning   FailedScheduling       pod/seaweedfs-filer-0                                     0/7 nodes are available: 1 node(s) were unschedulable, 3 Insufficient memory, 3 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 3 No preemption victims found for incoming pod, 4 Preemption is not helpful for scheduling.
seaweedfs      87m         Warning   FailedScheduling       pod/seaweedfs-filer-0                                     0/7 nodes are available: 2 node(s) had untolerated taint(s), 2 node(s) were unschedulable, 3 Insufficient memory. no new claims to deallocate, preemption: 0/7 nodes are available: 3 No preemption victims found for incoming pod, 4 Preemption is not helpful for scheduling.
seaweedfs      83m         Warning   FailedScheduling       pod/seaweedfs-filer-0                                     0/7 nodes are available: 2 node(s) had untolerated taint(s), 2 node(s) were unschedulable, 3 Insufficient memory. no new claims to deallocate, preemption: 0/7 nodes are available: 3 No preemption victims found for incoming pod, 4 Preemption is not helpful for scheduling.
velero         139m        Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1789778508122          Job has reached the specified backoff limit
velero         139m        Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789778513181   Job has reached the specified backoff limit
velero         139m        Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1789778518223       Job has reached the specified backoff limit
velero         134m        Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1789778808122          Job has reached the specified backoff limit
velero         134m        Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789778813181   Job has reached the specified backoff limit
velero         134m        Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1789778818225       Job has reached the specified backoff limit
kube-system    133m        Warning   Unhealthy              pod/etcd-nlk8s-ctrl01                               Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
cnpg-system    133m        Warning   Unhealthy              pod/cnpg-cloudnative-pg-6d8bdc546d-zl8gc                  Liveness probe failed: Get "https://10.0.6.45:9443/readyz": dial tcp 10.0.6.45:9443: connect: connection refused
kube-system    133m        Warning   Unhealthy              pod/kube-scheduler-nlk8s-ctrl01                     Readiness probe failed: Get "https://127.0.0.1:10259/readyz": dial tcp 127.0.0.1:10259: connect: connection refused
velero         129m        Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1789779108123          Job has reached the specified backoff limit
velero         129m        Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789779112247   Job has reached the specified backoff limit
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
- **StatefulSet: thanos-compactor** (/0)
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

### Namespace: `seaweedfs`

1/- **Deployment: seaweedfs-filer-sync** (1) → Ingress:nl-seaweedfs.example.net
- **StatefulSet: seaweedfs-filer** (1/2)
- **StatefulSet: seaweedfs-master** (3/3)
- **StatefulSet: seaweedfs-volume** (2/2)

**Storage:**
- PVC: data-filer-seaweedfs-filer-0 (20Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-filer-seaweedfs-filer-1 (20Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-seaweedfs-master-0 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-seaweedfs-master-1 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-seaweedfs-master-2 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-volume-0 (1000Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-volume-1 (1000Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: seaweedfs-filer-meta-1 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: seaweedfs-filer-meta-2 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)

**Secrets:**
- ExternalSecret: seaweedfs-filer-meta-backup-s3 (SecretSynced)
- ExternalSecret: seaweedfs-read-canary-s3 (SecretSynced)
- ExternalSecret: seaweedfs-s3-config (SecretSynced)

### Namespace: `synology-csi`

- **StatefulSet: synology-csi-controller** (1/1)

### Namespace: `velero`

1/- **Deployment: velero** (1) → Svc:velero-metrics (ClusterIP) → Ingress:velero.example.net
1/- **Deployment: velero-ui** (1) → Svc:velero-ui (NodePort) → Ingress:velero.example.net

**Secrets:**
- ExternalSecret: velero-repo-credentials (SecretSynced)
- ExternalSecret: velero-s3-credentials (SecretSynced)

### Namespace: `well-known`

1/- **Deployment: well-known** (1) → Svc:well-known (ClusterIP) → Ingress:status.example.net


---

## Resource Analysis

### Node Utilization
```
NAME                 CPU(cores)   CPU(%)   MEMORY(bytes)   MEMORY(%)   
nlk8s-ctrl01   1417m        35%      3171Mi          40%         
nlk8s-ctrl02   469m         11%      3846Mi          47%         
nlk8s-ctrl03   627m         15%      3764Mi          48%         
nlk8s-node01    140m         1%       1775Mi          18%         
nlk8s-node02    987m         12%      6341Mi          64%         
nlk8s-node03    1072m        13%      7887Mi          80%         
nlk8s-node04    673m         8%       7062Mi          71%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                644m         3541Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                535m         3371Mi          
seaweedfs                seaweedfs-volume-0                                                238m         314Mi           
logging                  promtail-5jr9j                                                    199m         90Mi            
kube-system              tetragon-mdsn9                                                    182m         272Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 149m         1978Mi          
seaweedfs                seaweedfs-filer-1                                                 146m         621Mi           
kube-system              etcd-nlk8s-ctrl03                                           113m         257Mi           
kube-system              cilium-jfgsw                                                      112m         336Mi           
kube-system              cilium-7rvww                                                      110m         369Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                644m         3541Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                535m         3371Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 149m         1978Mi          
awx                      my-awx-task-756d768868-bslc2                                      17m          1498Mi          
awx                      my-awx-web-f9c4bb98d-wcn4j                                        6m           1393Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 79m          1335Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 99m          1191Mi          
monitoring               bgpalerter-789f984488-cwmbg                                       2m           936Mi           
logging                  loki-0                                                            82m          892Mi           
kube-system              cilium-g5h5t                                                      44m          778Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
kube-system: CPU=2210m Mem=536Mi
monitoring: CPU=2100m Mem=10480Mi
awx: CPU=1855m Mem=3552Mi
seaweedfs: CPU=1650m Mem=8384Mi
ingress-nginx: CPU=1000m Mem=1024Mi
logging: CPU=850m Mem=2944Mi
argocd: CPU=750m Mem=1664Mi
velero: CPU=550m Mem=832Mi
kubernetes-dashboard: CPU=400m Mem=800Mi
cert-manager: CPU=100m Mem=224Mi
```

---

## Network & Security

### PodDisruptionBudgets
```
NAMESPACE         NAME                                              MIN AVAILABLE   MAX UNAVAILABLE   ALLOWED DISRUPTIONS   AGE
argocd            argocd-application-controller                     1               N/A               0                     295d
argocd            argocd-applicationset-controller                  1               N/A               0                     295d
argocd            argocd-redis                                      1               N/A               0                     295d
argocd            argocd-repo-server                                1               N/A               1                     295d
argocd            argocd-server                                     1               N/A               1                     295d
awx               awx-postgres-pdb                                  1               N/A               0                     295d
awx               awx-task-pdb                                      1               N/A               0                     295d
awx               awx-web-pdb                                       1               N/A               0                     295d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     295d
kube-system       coredns-pdb                                       1               N/A               1                     295d
kube-system       metrics-server-pdb                                1               N/A               0                     3d13h
monitoring        monitoring-grafana                                1               N/A               1                     160d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     160d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     160d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     295d
seaweedfs         seaweedfs-filer                                   1               N/A               0                     181d
seaweedfs         seaweedfs-filer-meta-primary                      1               N/A               0                     26d
seaweedfs         seaweedfs-master                                  2               N/A               1                     181d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     181d
```

### CiliumNetworkPolicies
- CiliumNetworkPolicies: 4
- CiliumClusterwideNetworkPolicies: 0

**Policies by namespace:**
- gatus: 1 policies
- logging: 1 policies
- pihole: 1 policies
- well-known: 1 policies

### Services by Type
| Type | Count |
|------|-------|
| ClusterIP | 79 |
| NodePort | 6 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   317d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               286d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 294d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                292d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 294d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 294d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   297d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        296d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        293d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        187d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   276d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        281d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        280d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        285d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        296d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        280d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        281d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        298d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        282d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        282d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        297d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   275d
```

---

## Storage

| Metric | Count |
|--------|-------|
| StorageClasses | 10 |
| PersistentVolumes | 24 |
| PersistentVolumeClaims | 23 |

### StorageClasses
```
NAME                                      PROVISIONER                                                     RECLAIMPOLICY   VOLUMEBINDINGMODE   ALLOWVOLUMEEXPANSION   AGE
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   298d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   318d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   295d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   295d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   295d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   295d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   295d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   295d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   295d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   295d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 21 |
| Certificates | 22 |
| ServiceMonitors | 32 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          297d   false
weekly-backup   Enabled   0 3 * * 0   6d           297d   false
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
ingress-nginx       	ingress-nginx         	16      	2026-09-11 15:51:51.079021102 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	8       	2026-08-16 19:44:19.392287363 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	14      	2026-09-15 17:26:08.780337956 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
metrics-server      	kube-system           	1       	2026-09-15 13:27:45.896794695 +0000 UTC	deployed	metrics-server-3.14.0                 	0.9.0      
monitoring          	monitoring            	36      	2026-09-18 13:06:08.622383879 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
reloader            	reloader              	1       	2026-09-15 00:36:24.969024643 +0000 UTC	deployed	reloader-2.2.17                       	v1.4.22    
seaweedfs           	seaweedfs             	22      	2026-09-15 17:30:22.895666703 +0000 UTC	deployed	seaweedfs-4.44.0                      	4.44       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   297d
awx                      Active   318d
bentopdf                 Active   293d
cert-manager             Active   292d
cilium-secrets           Active   294d
cilium-spire             Active   294d
cnpg-system              Active   26d
default                  Active   319d
echo-server              Active   187d
external-secrets         Active   293d
gatus                    Active   276d
gitlab-agent-k8s-agent   Active   298d
ingress-nginx            Active   317d
kube-node-lease          Active   319d
kube-public              Active   319d
kube-system              Active   319d
kubernetes-dashboard     Active   280d
logging                  Active   292d
monitoring               Active   318d
nfs-provisioner          Active   317d
opentofu-ns              Active   317d
pihole                   Active   298d
production               Active   298d
reloader                 Active   4d2h
seaweedfs                Active   282d
synology-csi             Active   295d
velero                   Active   297d
well-known               Active   275d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           297d
argocd                   argocd-notifications-controller                   1/1     1            1           188d
argocd                   argocd-redis                                      1/1     1            1           297d
argocd                   argocd-repo-server                                2/2     2            2           297d
argocd                   argocd-server                                     2/2     2            2           297d
awx                      awx-operator-controller-manager                   1/1     1            1           318d
awx                      my-awx-task                                       1/1     1            1           318d
awx                      my-awx-web                                        1/1     1            1           318d
bentopdf                 bentopdf                                          1/1     1            1           293d
cert-manager             cert-manager                                      1/1     1            1           292d
cert-manager             cert-manager-cainjector                           1/1     1            1           292d
cert-manager             cert-manager-webhook                              1/1     1            1           292d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           26d
echo-server              echo-server                                       1/1     1            1           187d
external-secrets         external-secrets                                  1/1     1            1           293d
external-secrets         external-secrets-cert-controller                  1/1     1            1           293d
external-secrets         external-secrets-webhook                          1/1     1            1           293d
gatus                    gatus                                             1/1     1            1           276d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           298d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           317d
kube-system              cilium-operator                                   1/1     1            1           294d
kube-system              clustermesh-apiserver                             1/1     1            1           286d
kube-system              coredns                                           2/2     2            2           319d
kube-system              hubble-relay                                      1/1     1            1           294d
kube-system              hubble-ui                                         1/1     1            1           294d
kube-system              metrics-server                                    1/1     1            1           3d13h
kube-system              tetragon-operator                                 1/1     1            1           273d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           280d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           280d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           280d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           280d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           280d
monitoring               bgpalerter                                        1/1     1            1           278d
monitoring               monitoring-grafana                                2/2     2            2           160d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           160d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           160d
monitoring               snmp-exporter                                     1/1     1            1           280d
monitoring               thanos-query                                      2/2     2            2           281d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           317d
pihole                   pihole                                            1/1     1            1           293d
reloader                 reloader-reloader                                 1/1     1            1           4d2h
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           281d
velero                   velero                                            1/1     1            1           297d
velero                   velero-ui                                         1/1     1            1           297d
well-known               well-known                                        1/1     1            1           275d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     297d
awx            my-awx-postgres-15                                     1/1     318d
cilium-spire   spire-server                                           1/1     294d
logging        loki                                                   1/1     273d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     160d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     160d
monitoring     thanos-compactor                                       0/0     3d9h
monitoring     thanos-store                                           2/2     281d
seaweedfs      seaweedfs-filer                                        1/2     282d
seaweedfs      seaweedfs-master                                       3/3     282d
seaweedfs      seaweedfs-volume                                       2/2     50d
synology-csi   synology-csi-controller                                1/1     295d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   294d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   294d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   294d
kube-system    kube-proxy                            7         7         6       7            6           kubernetes.io/os=linux   33d
kube-system    tetragon                              7         7         7       7            7           <none>                   273d
logging        loki-canary                           4         4         4       4            4           <none>                   281d
logging        promtail                              7         7         7       7            7           <none>                   292d
monitoring     goldpinger                            7         7         7       7            7           <none>                   285d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   160d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   295d
velero         node-agent                            4         4         4       4            4           <none>                   52d
```

---

*Full cluster context dump - v3.1.0*
