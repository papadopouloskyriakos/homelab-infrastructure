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

**Generated:** 2026-07-29 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | CRITICAL | ⚠️ |
| Unhealthy Pods | 16 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 3141 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.34.2 |
| CNI | Cilium 1.19.5 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 192 |

### Node Details (with Taints & Labels)

#### nlk8s-ctrl01
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 8005928Ki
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
- **CPU:** 4 | **Memory:** 8006944Ki
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node01
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8005712Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node02
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006756Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node03
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006732Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node04
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006740Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
```
velero                   kubernetes-dashboard-default-kopia-maintain-job-1785293164kpbfc   0/1   Error       0                  14m
velero                   kubernetes-dashboard-default-kopia-maintain-job-17852935595q7qv   0/1   Error       0                  8m19s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1785293857cvrg5   0/1   Error       0                  3m21s
velero                   logging-default-kopia-maintain-job-1785293174855-9llkc            0/1   Error       0                  14m
velero                   logging-default-kopia-maintain-job-1785293633648-ks6hc            0/1   Error       0                  7m5s
velero                   logging-default-kopia-maintain-job-1785293865143-2msgw            0/1   Error       0                  3m13s
velero                   monitoring-default-kopia-maintain-job-1785293184111-d6mcj         0/1   Error       0                  14m
velero                   monitoring-default-kopia-maintain-job-1785293464685-5zntc         0/1   Error       0                  9m54s
velero                   monitoring-default-kopia-maintain-job-1785293874252-jjbc8         0/1   Error       0                  3m4s
velero                   nfs-provisioner-default-kopia-maintain-job-1785293201309-sg28g    0/1   Error       0                  14m
velero                   seaweedfs-default-kopia-maintain-job-1785293192213-qbfnl          0/1   Error       0                  14m
velero                   seaweedfs-default-kopia-maintain-job-1785293496983-ft4r9          0/1   Error       0                  9m21s
velero                   seaweedfs-default-kopia-maintain-job-1785293885514-phv99          0/1   Error       0                  2m53s
velero                   synology-csi-default-kopia-maintain-job-1785293210391-r85ts       0/1   Error       0                  14m
velero                   synology-csi-default-kopia-maintain-job-1785293538242-dlzch       0/1   Error       0                  8m40s
velero                   synology-csi-default-kopia-maintain-job-1785293764686-x8j8c       0/1   Error       0                  4m52s
```

#### Unhealthy Pod Details

**velero/kubernetes-dashboard-default-kopia-maintain-job-1785293164kpbfc:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  14m   default-scheduler  Successfully assigned velero/kubernetes-dashboard-default-kopia-maintain-job-1785293164kpbfc to nlk8s-node01
  Normal  Pulled     14m   kubelet            Container image "velero/velero:v1.17.1" already present on machine
  Normal  Created    14m   kubelet            Created container: velero-repo-maintenance-container
  Normal  Started    14m   kubelet            Started container velero-repo-maintenance-container
```

**velero/kubernetes-dashboard-default-kopia-maintain-job-17852935595q7qv:**
```
Events:
  Type    Reason     Age    From               Message
  ----    ------     ----   ----               -------
  Normal  Scheduled  8m19s  default-scheduler  Successfully assigned velero/kubernetes-dashboard-default-kopia-maintain-job-17852935595q7qv to nlk8s-node01
  Normal  Pulled     8m18s  kubelet            Container image "velero/velero:v1.17.1" already present on machine
  Normal  Created    8m18s  kubelet            Created container: velero-repo-maintenance-container
  Normal  Started    8m18s  kubelet            Started container velero-repo-maintenance-container
```

**velero/kubernetes-dashboard-default-kopia-maintain-job-1785293857cvrg5:**
```
Events:
  Type    Reason     Age    From               Message
  ----    ------     ----   ----               -------
  Normal  Scheduled  3m21s  default-scheduler  Successfully assigned velero/kubernetes-dashboard-default-kopia-maintain-job-1785293857cvrg5 to nlk8s-node01
  Normal  Pulled     3m20s  kubelet            Container image "velero/velero:v1.17.1" already present on machine
  Normal  Created    3m20s  kubelet            Created container: velero-repo-maintenance-container
  Normal  Started    3m20s  kubelet            Started container velero-repo-maintenance-container
```

**velero/logging-default-kopia-maintain-job-1785293174855-9llkc:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  14m   default-scheduler  Successfully assigned velero/logging-default-kopia-maintain-job-1785293174855-9llkc to nlk8s-node01
  Normal  Pulled     14m   kubelet            Container image "velero/velero:v1.17.1" already present on machine
  Normal  Created    14m   kubelet            Created container: velero-repo-maintenance-container
  Normal  Started    14m   kubelet            Started container velero-repo-maintenance-container
```

**velero/logging-default-kopia-maintain-job-1785293633648-ks6hc:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  7m5s  default-scheduler  Successfully assigned velero/logging-default-kopia-maintain-job-1785293633648-ks6hc to nlk8s-node01
  Normal  Pulled     7m5s  kubelet            Container image "velero/velero:v1.17.1" already present on machine
  Normal  Created    7m5s  kubelet            Created container: velero-repo-maintenance-container
  Normal  Started    7m5s  kubelet            Started container velero-repo-maintenance-container
```

### High Restart Pods (>3 restarts)
- argocd/argocd-repo-server-7dfc645f84-qxz64: 4 restarts
- argocd/argocd-server-64dd47d8bf-fkr26: 28 restarts
- awx/awx-operator-controller-manager-6ffdf98f6-hwvqf: 16 restarts
- cilium-spire/spire-agent-49g4h: 21 restarts
- cilium-spire/spire-agent-mdslp: 8 restarts
- cilium-spire/spire-server-0: 13 restarts
- gitlab-agent-k8s-agent/k8s-agent-gitlab-agent-v2-8c85f5d4b-ng8lb: 19 restarts
- ingress-nginx/ingress-nginx-controller-8445475547-mxdrc: 7 restarts
- kube-system/cilium-operator-6cdbfb68d7-z6v2x: 5 restarts
- kube-system/clustermesh-apiserver-6c96779765-rmrzt: 34 restarts
- kube-system/etcd-nlk8s-ctrl01: 64 restarts
- kube-system/hubble-ui-6bb97d8894-nnkx5: 19 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 1996 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 58 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 107 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 37 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 92 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 37 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 34 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 37 restarts
- kube-system/tetragon-75hdg: 6 restarts
- kube-system/tetragon-878gv: 4 restarts
- kube-system/tetragon-mdsn9: 18 restarts
- kube-system/tetragon-tbcc7: 4 restarts
- kube-system/tetragon-vbs6v: 14 restarts
- kubernetes-dashboard/kubernetes-dashboard-kong-5c7f96dd9b-fgxd9: 13 restarts
- logging/promtail-hp5sc: 7 restarts
- logging/promtail-ng69s: 4 restarts
- monitoring/goldpinger-25hf5: 35 restarts
- monitoring/goldpinger-6dj9l: 25 restarts
- monitoring/goldpinger-n2fzm: 7 restarts
- monitoring/goldpinger-zxtb9: 6 restarts
- monitoring/monitoring-kube-prometheus-operator-67d8d4c647-5955s: 30 restarts
- monitoring/monitoring-kube-state-metrics-75f9fff55b-6cc8x: 6 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 174 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 6 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 35 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-0: 12 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b4956jjmld: 41 restarts
- seaweedfs/seaweedfs-filer-0: 26 restarts
- seaweedfs/seaweedfs-filer-1: 32 restarts
- synology-csi/synology-csi-node-577mq: 10 restarts
- synology-csi/synology-csi-node-kxrjb: 14 restarts
- synology-csi/synology-csi-node-l72f8: 4 restarts
- synology-csi/synology-csi-node-ptwb8: 4 restarts
- synology-csi/synology-csi-node-zch7n: 18 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE                LAST SEEN   TYPE      REASON                 OBJECT                                                                MESSAGE
velero                   59m         Warning   BackoffLimitExceeded   job/logging-default-kopia-maintain-job-1785290464677                  Job has reached the specified backoff limit
velero                   59m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1785290481769               Job has reached the specified backoff limit
velero                   59m         Warning   BackoffLimitExceeded   job/seaweedfs-default-kopia-maintain-job-1785290487881                Job has reached the specified backoff limit
velero                   58m         Warning   BackoffLimitExceeded   job/synology-csi-default-kopia-maintain-job-1785290504967             Job has reached the specified backoff limit
velero                   58m         Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1785290524202     Job has reached the specified backoff limit
velero                   54m         Warning   BackoffLimitExceeded   job/seaweedfs-default-kopia-maintain-job-1785290764678                Job has reached the specified backoff limit
velero                   54m         Warning   BackoffLimitExceeded   job/synology-csi-default-kopia-maintain-job-1785290782791             Job has reached the specified backoff limit
velero                   54m         Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1785290799874     Job has reached the specified backoff limit
velero                   53m         Warning   BackoffLimitExceeded   job/logging-default-kopia-maintain-job-1785290820942                  Job has reached the specified backoff limit
velero                   53m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1785290837023               Job has reached the specified backoff limit
default                  53m         Warning   SystemOOM              node/nlk8s-node03                                                System OOM encountered, victim process: weed, pid: 3675937
default                  53m         Warning   SystemOOM              node/nlk8s-node02                                                System OOM encountered, victim process: weed, pid: 3822222
monitoring               50m         Warning   Unhealthy              pod/goldpinger-25hf5                                                  Liveness probe failed: Get "http://10.0.3.98:8080/healthz": dial tcp 10.0.3.98:8080: connect: connection refused
monitoring               50m         Warning   Unhealthy              pod/goldpinger-25hf5                                                  Readiness probe failed: Get "http://10.0.3.98:8080/healthz": dial tcp 10.0.3.98:8080: connect: connection refused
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

### Namespace: `default`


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
- **StatefulSet: thanos-compactor** (1/1)
- **StatefulSet: thanos-store** (2/2)

**Storage:**
- PVC: alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: data-thanos-compactor-0 (50Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: data-thanos-store-0 (20Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: data-thanos-store-1 (20Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: monitoring-grafana (20Gi, Bound, sc:nfs-client)
- PVC: prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0 (200Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1 (200Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)

**Secrets:**
- ExternalSecret: monitoring-finops-db-ro (SecretSynced)
- ExternalSecret: monitoring-grafana (SecretSynced)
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

### Namespace: `seaweedfs`

1/- **Deployment: seaweedfs-filer-sync** (1) → Ingress:nl-seaweedfs.example.net
- **StatefulSet: seaweedfs-filer** (2/2)
- **StatefulSet: seaweedfs-master** (3/3)
- **StatefulSet: seaweedfs-volume** (2/2)

**Storage:**
- PVC: data-filer-seaweedfs-filer-0 (20Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-filer-seaweedfs-filer-1 (20Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-seaweedfs-master-0 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-seaweedfs-master-1 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-seaweedfs-master-2 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-volume-0 (500Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-volume-1 (500Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)

**Secrets:**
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
nlk8s-ctrl01   1355m        33%      3160Mi          40%         
nlk8s-ctrl02   1406m        35%      3344Mi          41%         
nlk8s-ctrl03   362m         9%       3175Mi          40%         
nlk8s-node01    434m         5%       3319Mi          42%         
nlk8s-node02    549m         6%       5648Mi          72%         
nlk8s-node03    938m         11%      6840Mi          87%         
nlk8s-node04    669m         8%       4488Mi          57%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 367m         1559Mi          
kube-system              etcd-nlk8s-ctrl02                                           271m         152Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                268m         1684Mi          
kube-system              tetragon-mdsn9                                                    237m         641Mi           
kube-system              cilium-64v2f                                                      201m         189Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                165m         1643Mi          
seaweedfs                seaweedfs-filer-1                                                 132m         970Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                                 130m         1326Mi          
logging                  promtail-ng69s                                                    124m         123Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 121m         1567Mi          
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                268m         1684Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                165m         1643Mi          
awx                      my-awx-task-756d768868-k9sdd                                      21m          1637Mi          
logging                  loki-0                                                            110m         1627Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 121m         1567Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 367m         1559Mi          
awx                      my-awx-web-55ccb47b58-876cl                                       10m          1444Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 130m         1326Mi          
seaweedfs                seaweedfs-filer-1                                                 132m         970Mi           
monitoring               monitoring-grafana-b54c68dbb-zxxsd                                10m          726Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
monitoring: CPU=2160m Mem=9904Mi
kube-system: CPU=2060m Mem=472Mi
awx: CPU=1855m Mem=3552Mi
seaweedfs: CPU=1200m Mem=3968Mi
ingress-nginx: CPU=1000m Mem=1024Mi
logging: CPU=850m Mem=2944Mi
argocd: CPU=750m Mem=1664Mi
velero: CPU=550m Mem=704Mi
kubernetes-dashboard: CPU=400m Mem=800Mi
pihole: CPU=100m Mem=256Mi
```

---

## Network & Security

### PodDisruptionBudgets
```
NAMESPACE         NAME                                              MIN AVAILABLE   MAX UNAVAILABLE   ALLOWED DISRUPTIONS   AGE
argocd            argocd-application-controller                     1               N/A               0                     243d
argocd            argocd-applicationset-controller                  1               N/A               0                     243d
argocd            argocd-redis                                      1               N/A               0                     243d
argocd            argocd-repo-server                                1               N/A               1                     243d
argocd            argocd-server                                     1               N/A               1                     243d
awx               awx-postgres-pdb                                  1               N/A               0                     243d
awx               awx-task-pdb                                      1               N/A               0                     243d
awx               awx-web-pdb                                       1               N/A               0                     243d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     243d
kube-system       coredns-pdb                                       1               N/A               1                     243d
kube-system       metrics-server-pdb                                1               N/A               0                     243d
monitoring        monitoring-grafana                                1               N/A               1                     108d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     108d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     108d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     243d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     129d
seaweedfs         seaweedfs-master                                  2               N/A               1                     129d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     129d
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
| ClusterIP | 72 |
| NodePort | 6 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   265d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               234d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 242d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                240d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 242d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 242d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   245d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        244d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        241d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        135d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   224d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        229d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        228d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        233d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        244d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        228d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        229d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        246d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        230d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        230d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        245d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   223d
```

---

## Storage

| Metric | Count |
|--------|-------|
| StorageClasses | 10 |
| PersistentVolumes | 22 |
| PersistentVolumeClaims | 21 |

### StorageClasses
```
NAME                                      PROVISIONER                                                     RECLAIMPOLICY   VOLUMEBINDINGMODE   ALLOWVOLUMEEXPANSION   AGE
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   246d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   266d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   243d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   243d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   243d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   243d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   243d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   243d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   243d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   243d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 16 |
| Certificates | 21 |
| ServiceMonitors | 28 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   61m          245d   
weekly-backup   Enabled   0 3 * * 0   3d           245d   
```

### Recent Backups (last 5)
```
daily-backup-20260722020024    12h
daily-backup-20260718020019    12h
daily-backup-20260715020016    12h
daily-backup-20260714020015    12h
daily-backup-20260721020023    12h
```

---

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	9       	2026-03-15 17:16:45.748376325 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	21      	2026-07-07 13:27:42.463449823 +0000 UTC	deployed	cilium-1.19.5                         	1.19.5     
external-secrets    	external-secrets      	2       	2025-12-16 13:20:23.175188029 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	14      	2026-07-07 14:07:26.472035985 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	7       	2026-07-07 14:02:10.666450172 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	12      	2026-07-07 13:12:39.944244427 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
monitoring          	monitoring            	20      	2026-07-27 01:38:18.157238752 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	9       	2026-07-07 02:57:34.790670101 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   245d
awx                      Active   266d
bentopdf                 Active   241d
cert-manager             Active   240d
cilium-secrets           Active   242d
cilium-spire             Active   242d
default                  Active   267d
echo-server              Active   135d
external-secrets         Active   241d
gatus                    Active   224d
gitlab-agent-k8s-agent   Active   246d
ingress-nginx            Active   265d
kube-node-lease          Active   267d
kube-public              Active   267d
kube-system              Active   267d
kubernetes-dashboard     Active   228d
logging                  Active   240d
monitoring               Active   266d
nfs-provisioner          Active   265d
opentofu-ns              Active   265d
pihole                   Active   246d
production               Active   246d
seaweedfs                Active   230d
synology-csi             Active   243d
velero                   Active   245d
well-known               Active   223d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           245d
argocd                   argocd-notifications-controller                   1/1     1            1           136d
argocd                   argocd-redis                                      1/1     1            1           245d
argocd                   argocd-repo-server                                2/2     2            2           245d
argocd                   argocd-server                                     2/2     2            2           245d
awx                      awx-operator-controller-manager                   1/1     1            1           266d
awx                      my-awx-task                                       1/1     1            1           266d
awx                      my-awx-web                                        1/1     1            1           266d
bentopdf                 bentopdf                                          1/1     1            1           241d
cert-manager             cert-manager                                      1/1     1            1           240d
cert-manager             cert-manager-cainjector                           1/1     1            1           240d
cert-manager             cert-manager-webhook                              1/1     1            1           240d
echo-server              echo-server                                       1/1     1            1           135d
external-secrets         external-secrets                                  1/1     1            1           241d
external-secrets         external-secrets-cert-controller                  1/1     1            1           241d
external-secrets         external-secrets-webhook                          1/1     1            1           241d
gatus                    gatus                                             1/1     1            1           224d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           246d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           265d
kube-system              cilium-operator                                   1/1     1            1           242d
kube-system              clustermesh-apiserver                             1/1     1            1           234d
kube-system              coredns                                           2/2     2            2           267d
kube-system              hubble-relay                                      1/1     1            1           242d
kube-system              hubble-ui                                         1/1     1            1           242d
kube-system              metrics-server                                    1/1     1            1           266d
kube-system              tetragon-operator                                 1/1     1            1           221d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           228d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           228d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           228d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           228d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           228d
monitoring               bgpalerter                                        1/1     1            1           226d
monitoring               monitoring-grafana                                2/2     2            2           108d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           108d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           108d
monitoring               snmp-exporter                                     1/1     1            1           228d
monitoring               thanos-query                                      2/2     2            2           229d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           265d
pihole                   pihole                                            1/1     1            1           241d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           229d
velero                   velero                                            1/1     1            1           245d
velero                   velero-ui                                         1/1     1            1           245d
well-known               well-known                                        1/1     1            1           223d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     245d
awx            my-awx-postgres-15                                     1/1     266d
cilium-spire   spire-server                                           1/1     242d
logging        loki                                                   1/1     221d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     108d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       1/2     108d
monitoring     thanos-compactor                                       1/1     229d
monitoring     thanos-store                                           2/2     229d
seaweedfs      seaweedfs-filer                                        2/2     230d
seaweedfs      seaweedfs-master                                       3/3     230d
seaweedfs      seaweedfs-volume                                       2/2     230d
synology-csi   synology-csi-controller                                1/1     243d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   242d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   242d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   242d
kube-system    tetragon                              7         7         7       7            7           <none>                   221d
logging        loki-canary                           4         4         4       4            4           <none>                   229d
logging        promtail                              7         7         7       7            7           <none>                   240d
monitoring     goldpinger                            7         7         7       7            7           <none>                   233d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   108d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   243d
velero         node-agent                            4         4         4       4            4           <none>                   13h
```

---

*Full cluster context dump - v3.1.0*
