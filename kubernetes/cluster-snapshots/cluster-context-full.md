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

**Generated:** 2026-08-15 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | CRITICAL | ⚠️ |
| Unhealthy Pods | 18 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 1431 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.34.2 |
| CNI | Cilium 1.19.5 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 191 |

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
- **CPU:** 4 | **Memory:** 8003704Ki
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
- **CPU:** 8 | **Memory:** 8006716Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node03
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006728Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node04
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006716Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
```
velero                   monitoring-default-kopia-maintain-job-1786762239728-wz56h         0/1   Error       0                10m
velero                   monitoring-default-kopia-maintain-job-1786762539730-82dj9         0/1   Error       0                5m18s
velero                   monitoring-default-kopia-maintain-job-1786762839766-wp457         0/1   Error       0                17s
velero                   nfs-provisioner-default-kopia-maintain-job-1786040876571-6bjxq    0/1   Error       0                8d
velero                   nfs-provisioner-default-kopia-maintain-job-1786041167440-x8kbw    0/1   Error       0                8d
velero                   nfs-provisioner-default-kopia-maintain-job-1786041455209-5bhtz    0/1   Error       0                8d
velero                   pihole-default-kopia-maintain-job-1786040852187-99d5q             0/1   Error       0                8d
velero                   pihole-default-kopia-maintain-job-1786041143027-7bfsl             0/1   Error       0                8d
velero                   pihole-default-kopia-maintain-job-1786041487800-cm7xb             0/1   Error       0                8d
velero                   seaweedfs-default-kopia-maintain-job-1786040856243-5mlk6          0/1   Error       0                8d
velero                   seaweedfs-default-kopia-maintain-job-1786041147068-szc9f          0/1   Error       0                8d
velero                   seaweedfs-default-kopia-maintain-job-1786041434895-5md9m          0/1   Error       0                8d
velero                   velero-resttest-default-kopia-maintain-job-1786040860311-rq69r    0/1   Error       0                8d
velero                   velero-resttest-default-kopia-maintain-job-1786041151140-k7b4s    0/1   Error       0                8d
velero                   velero-resttest-default-kopia-maintain-job-1786041438983-fdkgv    0/1   Error       0                8d
velero                   velero-rt-default-kopia-maintain-job-1786040864370-kv498          0/1   Error       0                8d
velero                   velero-rt-default-kopia-maintain-job-1786041155220-whvtw          0/1   Error       0                8d
velero                   velero-rt-default-kopia-maintain-job-1786041443052-pvhfv          0/1   Error       0                8d
```

#### Unhealthy Pod Details

**velero/monitoring-default-kopia-maintain-job-1786762239728-wz56h:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  10m   default-scheduler  Successfully assigned velero/monitoring-default-kopia-maintain-job-1786762239728-wz56h to nlk8s-node03
  Normal  Pulled     10m   kubelet            Container image "velero/velero:v1.17.1" already present on machine
  Normal  Created    10m   kubelet            Created container: velero-repo-maintenance-container
  Normal  Started    10m   kubelet            Started container velero-repo-maintenance-container
```

**velero/monitoring-default-kopia-maintain-job-1786762539730-82dj9:**
```
Events:
  Type    Reason     Age    From               Message
  ----    ------     ----   ----               -------
  Normal  Scheduled  5m18s  default-scheduler  Successfully assigned velero/monitoring-default-kopia-maintain-job-1786762539730-82dj9 to nlk8s-node03
  Normal  Pulled     5m17s  kubelet            Container image "velero/velero:v1.17.1" already present on machine
  Normal  Created    5m17s  kubelet            Created container: velero-repo-maintenance-container
  Normal  Started    5m17s  kubelet            Started container velero-repo-maintenance-container
```

**velero/monitoring-default-kopia-maintain-job-1786762839766-wp457:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  17s   default-scheduler  Successfully assigned velero/monitoring-default-kopia-maintain-job-1786762839766-wp457 to nlk8s-node03
  Normal  Pulled     16s   kubelet            Container image "velero/velero:v1.17.1" already present on machine
  Normal  Created    16s   kubelet            Created container: velero-repo-maintenance-container
  Normal  Started    16s   kubelet            Started container velero-repo-maintenance-container
```

**velero/nfs-provisioner-default-kopia-maintain-job-1786040876571-6bjxq:**
```
Events:                      <none>
```

**velero/nfs-provisioner-default-kopia-maintain-job-1786041167440-x8kbw:**
```
Events:                      <none>
```

### High Restart Pods (>3 restarts)
- awx/awx-operator-controller-manager-6ffdf98f6-2k2jd: 5 restarts
- awx/my-awx-web-55ccb47b58-m95v8: 122 restarts
- cilium-spire/spire-agent-44qs8: 129 restarts
- cilium-spire/spire-agent-49g4h: 29 restarts
- cilium-spire/spire-agent-6lc7n: 130 restarts
- cilium-spire/spire-agent-mdslp: 133 restarts
- ingress-nginx/ingress-nginx-controller-8445475547-52656: 42 restarts
- ingress-nginx/ingress-nginx-controller-8445475547-lk4fg: 45 restarts
- kube-system/cilium-operator-6cdbfb68d7-z6v2x: 15 restarts
- kube-system/clustermesh-apiserver-6c96779765-f9j6x: 10 restarts
- kube-system/etcd-nlk8s-ctrl01: 64 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 110 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 40 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 96 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 40 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 35 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 42 restarts
- kube-system/tetragon-5gk99: 5 restarts
- kube-system/tetragon-75hdg: 6 restarts
- kube-system/tetragon-878gv: 6 restarts
- kube-system/tetragon-jz2b6: 4 restarts
- kube-system/tetragon-mdsn9: 18 restarts
- kube-system/tetragon-tbcc7: 6 restarts
- kube-system/tetragon-vbs6v: 14 restarts
- logging/promtail-hp5sc: 7 restarts
- logging/promtail-ng69s: 4 restarts
- monitoring/goldpinger-25hf5: 47 restarts
- monitoring/goldpinger-6dj9l: 25 restarts
- monitoring/goldpinger-n2fzm: 9 restarts
- monitoring/goldpinger-zxtb9: 6 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 174 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 8 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 45 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-1: 4 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b4956ccdmf: 4 restarts
- seaweedfs/seaweedfs-filer-sync-f7489458c-tgvcj: 5 restarts
- synology-csi/synology-csi-node-4nxcz: 4 restarts
- synology-csi/synology-csi-node-577mq: 10 restarts
- synology-csi/synology-csi-node-kxrjb: 14 restarts
- synology-csi/synology-csi-node-l72f8: 6 restarts
- synology-csi/synology-csi-node-ptwb8: 6 restarts
- synology-csi/synology-csi-node-sfdmg: 4 restarts
- synology-csi/synology-csi-node-zch7n: 18 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON                 OBJECT                                                    MESSAGE
kube-system   60m         Warning   Unhealthy              pod/kube-scheduler-nlk8s-ctrl01                     Readiness probe failed: Get "https://127.0.0.1:10259/readyz": dial tcp 127.0.0.1:10259: connect: connection refused
velero        60m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786759239720   Job has reached the specified backoff limit
velero        55m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786759539721   Job has reached the specified backoff limit
velero        50m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786759840657   Job has reached the specified backoff limit
argocd        47m         Warning   Unhealthy              pod/argocd-repo-server-7dfc645f84-q6mbm                   Liveness probe failed: Get "http://10.0.6.93:8084/healthz?full=true": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
velero        45m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786760139724   Job has reached the specified backoff limit
velero        40m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786760444760   Job has reached the specified backoff limit
velero        34m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786760759148   Job has reached the specified backoff limit
velero        30m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786761039725   Job has reached the specified backoff limit
velero        25m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786761339830   Job has reached the specified backoff limit
kube-system   24m         Warning   Unhealthy              pod/etcd-nlk8s-ctrl01                               Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system   24m         Warning   Unhealthy              pod/cilium-operator-6cdbfb68d7-z6v2x                      Readiness probe failed: Get "http://127.0.0.1:9234/healthz": dial tcp 127.0.0.1:9234: connect: connection refused
velero        20m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786761639727   Job has reached the specified backoff limit
velero        15m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786761939727   Job has reached the specified backoff limit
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
- PVC: data-seaweedfs-volume-0 (1000Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-volume-1 (1000Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)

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
nlk8s-ctrl01   1377m        34%      3130Mi          40%         
nlk8s-ctrl02   1214m        30%      2992Mi          36%         
nlk8s-ctrl03   282m         7%       3430Mi          43%         
nlk8s-node01    368m         4%       6259Mi          80%         
nlk8s-node02    380m         4%       5482Mi          70%         
nlk8s-node03    324m         4%       4267Mi          54%         
nlk8s-node04    343m         4%       4191Mi          53%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 260m         1037Mi          
kube-system              etcd-nlk8s-ctrl02                                           226m         129Mi           
kube-system              cilium-64v2f                                                      195m         278Mi           
logging                  promtail-m2gzm                                                    172m         76Mi            
kube-system              tetragon-mdsn9                                                    148m         659Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 89m          1067Mi          
kube-system              tetragon-vbs6v                                                    87m          152Mi           
kube-system              cilium-5v9vw                                                      86m          297Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                                 84m          1243Mi          
kube-system              cilium-8v6d6                                                      77m          294Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                52m          1687Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                44m          1577Mi          
awx                      my-awx-task-756d768868-xs8gc                                      13m          1528Mi          
logging                  loki-0                                                            46m          1430Mi          
seaweedfs                seaweedfs-filer-1                                                 76m          1427Mi          
awx                      my-awx-web-55ccb47b58-m95v8                                       5m           1396Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 84m          1243Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 89m          1067Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 260m         1037Mi          
seaweedfs                seaweedfs-filer-0                                                 14m          886Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
monitoring: CPU=2160m Mem=10928Mi
kube-system: CPU=2060m Mem=472Mi
awx: CPU=1855m Mem=3552Mi
seaweedfs: CPU=1200m Mem=7424Mi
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
argocd            argocd-application-controller                     1               N/A               0                     260d
argocd            argocd-applicationset-controller                  1               N/A               0                     260d
argocd            argocd-redis                                      1               N/A               0                     260d
argocd            argocd-repo-server                                1               N/A               1                     260d
argocd            argocd-server                                     1               N/A               1                     260d
awx               awx-postgres-pdb                                  1               N/A               0                     260d
awx               awx-task-pdb                                      1               N/A               0                     260d
awx               awx-web-pdb                                       1               N/A               0                     260d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     260d
kube-system       coredns-pdb                                       1               N/A               1                     260d
kube-system       metrics-server-pdb                                1               N/A               0                     260d
monitoring        monitoring-grafana                                1               N/A               1                     125d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     125d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     125d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     260d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     146d
seaweedfs         seaweedfs-master                                  2               N/A               1                     146d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     146d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   282d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               251d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 259d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                257d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 259d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 259d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   262d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        261d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        258d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        152d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   241d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        246d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        245d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        250d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        261d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        245d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        246d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        263d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        247d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        247d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        262d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   240d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   263d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   283d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   260d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   260d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   260d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   260d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   260d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   260d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   260d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   260d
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
daily-backup    Enabled   0 2 * * *   60m          262d   false
weekly-backup   Enabled   0 3 * * 0   6d           262d   false
```

### Recent Backups (last 5)
```
daily-backup-20260810020025    5d1h
daily-backup-20260811020026    4d1h
daily-backup-20260812020027    3d1h
daily-backup-20260813020028    2d1h
daily-backup-20260814020040    25h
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
monitoring          	monitoring            	25      	2026-08-08 11:43:47.608387062 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	15      	2026-08-01 04:01:07.781707084 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   262d
awx                      Active   283d
bentopdf                 Active   258d
cert-manager             Active   257d
cilium-secrets           Active   259d
cilium-spire             Active   259d
default                  Active   284d
echo-server              Active   152d
external-secrets         Active   258d
gatus                    Active   241d
gitlab-agent-k8s-agent   Active   263d
ingress-nginx            Active   282d
kube-node-lease          Active   284d
kube-public              Active   284d
kube-system              Active   284d
kubernetes-dashboard     Active   245d
logging                  Active   257d
monitoring               Active   283d
nfs-provisioner          Active   282d
opentofu-ns              Active   282d
pihole                   Active   263d
production               Active   263d
seaweedfs                Active   247d
synology-csi             Active   260d
velero                   Active   262d
well-known               Active   240d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           262d
argocd                   argocd-notifications-controller                   1/1     1            1           153d
argocd                   argocd-redis                                      1/1     1            1           262d
argocd                   argocd-repo-server                                2/2     2            2           262d
argocd                   argocd-server                                     2/2     2            2           262d
awx                      awx-operator-controller-manager                   1/1     1            1           283d
awx                      my-awx-task                                       1/1     1            1           283d
awx                      my-awx-web                                        1/1     1            1           283d
bentopdf                 bentopdf                                          1/1     1            1           258d
cert-manager             cert-manager                                      1/1     1            1           257d
cert-manager             cert-manager-cainjector                           1/1     1            1           257d
cert-manager             cert-manager-webhook                              1/1     1            1           257d
echo-server              echo-server                                       1/1     1            1           152d
external-secrets         external-secrets                                  1/1     1            1           258d
external-secrets         external-secrets-cert-controller                  1/1     1            1           258d
external-secrets         external-secrets-webhook                          1/1     1            1           258d
gatus                    gatus                                             1/1     1            1           241d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           263d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           282d
kube-system              cilium-operator                                   1/1     1            1           259d
kube-system              clustermesh-apiserver                             1/1     1            1           251d
kube-system              coredns                                           2/2     2            2           284d
kube-system              hubble-relay                                      1/1     1            1           259d
kube-system              hubble-ui                                         1/1     1            1           259d
kube-system              metrics-server                                    1/1     1            1           283d
kube-system              tetragon-operator                                 1/1     1            1           238d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           245d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           245d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           245d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           245d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           245d
monitoring               bgpalerter                                        1/1     1            1           243d
monitoring               monitoring-grafana                                2/2     2            2           125d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           125d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           125d
monitoring               snmp-exporter                                     1/1     1            1           245d
monitoring               thanos-query                                      2/2     2            2           246d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           282d
pihole                   pihole                                            1/1     1            1           258d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           246d
velero                   velero                                            1/1     1            1           262d
velero                   velero-ui                                         1/1     1            1           262d
well-known               well-known                                        1/1     1            1           240d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     262d
awx            my-awx-postgres-15                                     1/1     283d
cilium-spire   spire-server                                           1/1     259d
logging        loki                                                   1/1     238d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     125d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     125d
monitoring     thanos-compactor                                       1/1     246d
monitoring     thanos-store                                           2/2     246d
seaweedfs      seaweedfs-filer                                        2/2     247d
seaweedfs      seaweedfs-master                                       3/3     247d
seaweedfs      seaweedfs-volume                                       2/2     15d
synology-csi   synology-csi-controller                                1/1     260d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   259d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   259d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   259d
kube-system    tetragon                              7         7         7       7            7           <none>                   238d
logging        loki-canary                           4         4         4       4            4           <none>                   246d
logging        promtail                              7         7         7       7            7           <none>                   257d
monitoring     goldpinger                            7         7         7       7            7           <none>                   250d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   125d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   260d
velero         node-agent                            4         4         4       4            4           <none>                   17d
```

---

*Full cluster context dump - v3.1.0*
