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

**Generated:** 2026-09-13 03:00:02 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | CRITICAL | ⚠️ |
| Unhealthy Pods | 26 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 7567 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.36.3 |
| CNI | Cilium 1.20.0 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 190 |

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
- **Status:** Unknown
- **CPU:** 8 | **Memory:** 16246548Ki
- **Taints:** node.kubernetes.io/unreachable=:NoSchedule, node.cilium.io/agent-not-ready=:NoSchedule, node.kubernetes.io/unreachable=:NoExecute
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
- **CPU:** 8 | **Memory:** 12117776Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
```
awx                      awx-operator-controller-manager-6ffdf98f6-m9gvc                   2/2   Terminating        2 (18d ago)      19d
awx                      awx-pg-dump-29816895-2lmjw                                        0/1   Error              0                2d22h
awx                      awx-pg-dump-29816895-ptmjh                                        0/1   Error              0                2d22h
awx                      awx-pg-dump-29816895-rch6k                                        0/1   Error              0                2d22h
awx                      awx-pg-dump-29818335-289lw                                        0/1   Error              0                46h
awx                      awx-pg-dump-29818335-rpvw5                                        0/1   Error              0                46h
awx                      awx-pg-dump-29818335-wnrhx                                        0/1   Error              0                46h
cnpg-system              cnpg-cloudnative-pg-6d8bdc546d-xtt94                              1/1   Terminating        1 (18d ago)      19d
kube-system              kube-proxy-qn8md                                                  0/1   CrashLoopBackOff   5501 (92s ago)   27d
monitoring               thanos-bucket-cleanup-20260910b-szsnw                             0/1   StartError         0                2d5h
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner-75b84759cfskglb   1/1   Terminating        2 (18d ago)      19d
seaweedfs                seaweedfs-read-canary-29817743-cj88b                              0/1   Error              0                2d8h
seaweedfs                seaweedfs-read-canary-29817743-nn57g                              0/1   Error              0                2d8h
seaweedfs                seaweedfs-read-canary-29818823-fgt6s                              0/1   Error              0                38h
seaweedfs                seaweedfs-read-canary-29818823-p6pkd                              0/1   Error              0                38h
seaweedfs                thanos-corrupt-meta-delete-20260910-22mnh                         0/1   Error              0                2d5h
velero                   awx-default-kopia-maintain-job-1789267601439-sjf4r                0/1   Error              0                14m
velero                   awx-default-kopia-maintain-job-1789267897429-t4dkl                0/1   Error              0                9m18s
velero                   awx-default-kopia-maintain-job-1789268197418-jkkcf                0/1   Error              0                4m18s
velero                   monitoring-default-kopia-maintain-job-1789267593388-dj5mm         0/1   Error              0                14m
velero                   monitoring-default-kopia-maintain-job-1789267901457-phzqf         0/1   Error              0                9m14s
velero                   monitoring-default-kopia-maintain-job-1789268201441-cmjnw         0/1   Error              0                4m14s
velero                   node-agent-55hgg                                                  1/1   Terminating        1 (19d ago)      19d
velero                   pihole-default-kopia-maintain-job-1789267597415-nbd49             0/1   Error              0                14m
velero                   pihole-default-kopia-maintain-job-1789267893388-p2szr             0/1   Error              0                9m22s
velero                   pihole-default-kopia-maintain-job-1789268193389-2dnd2             0/1   Error              0                4m22s
```

#### Unhealthy Pod Details

**awx/awx-operator-controller-manager-6ffdf98f6-m9gvc:**
```
Events:                      <none>
```

**awx/awx-pg-dump-29816895-2lmjw:**
```
Events:                      <none>
```

**awx/awx-pg-dump-29816895-ptmjh:**
```
Events:                      <none>
```

**awx/awx-pg-dump-29816895-rch6k:**
```
Events:                      <none>
```

**awx/awx-pg-dump-29818335-289lw:**
```
Events:                      <none>
```

### High Restart Pods (>3 restarts)
- awx/my-awx-task-756d768868-bslc2: 6 restarts
- cilium-spire/spire-agent-2xj9z: 258 restarts
- cilium-spire/spire-agent-bf7g7: 261 restarts
- cilium-spire/spire-agent-hpld8: 259 restarts
- cilium-spire/spire-agent-sm9xs: 259 restarts
- cilium-spire/spire-agent-xk8cl: 258 restarts
- cilium-spire/spire-agent-zqpt4: 261 restarts
- kube-system/cilium-operator-84c4fb58c7-jlhkp: 4 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 9 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 6 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 4 restarts
- kube-system/kube-proxy-qn8md: 5501 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 5 restarts
- kube-system/tetragon-5gk99: 9 restarts
- kube-system/tetragon-75hdg: 10 restarts
- kube-system/tetragon-878gv: 8 restarts
- kube-system/tetragon-jz2b6: 8 restarts
- kube-system/tetragon-mdsn9: 27 restarts
- kube-system/tetragon-tbcc7: 10 restarts
- kube-system/tetragon-vbs6v: 16 restarts
- logging/promtail-5jr9j: 6 restarts
- logging/promtail-hp5sc: 8 restarts
- logging/promtail-m2gzm: 4 restarts
- logging/promtail-ng69s: 6 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 176 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 10 restarts
- monitoring/monitoring-prometheus-node-exporter-88hp8: 4 restarts
- monitoring/monitoring-prometheus-node-exporter-vgp6b: 4 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 47 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-75b84759cfxcjmf: 4 restarts
- synology-csi/synology-csi-node-4nxcz: 8 restarts
- synology-csi/synology-csi-node-kxrjb: 17 restarts
- synology-csi/synology-csi-node-l72f8: 9 restarts
- synology-csi/synology-csi-node-ptwb8: 10 restarts
- synology-csi/synology-csi-node-sfdmg: 8 restarts
- synology-csi/synology-csi-node-zch7n: 27 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON                 OBJECT                                                    MESSAGE
velero        59m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1789264893381       Job has reached the specified backoff limit
velero        59m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1789264897413          Job has reached the specified backoff limit
velero        59m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789264901439   Job has reached the specified backoff limit
velero        54m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1789265193382       Job has reached the specified backoff limit
velero        54m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1789265198424          Job has reached the specified backoff limit
velero        54m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789265203450   Job has reached the specified backoff limit
velero        49m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1789265493383          Job has reached the specified backoff limit
velero        49m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789265498422   Job has reached the specified backoff limit
velero        49m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1789265502447       Job has reached the specified backoff limit
velero        44m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1789265793384       Job has reached the specified backoff limit
velero        44m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1789265797410          Job has reached the specified backoff limit
velero        44m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789265801456   Job has reached the specified backoff limit
velero        39m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1789266093385          Job has reached the specified backoff limit
velero        39m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789266098412   Job has reached the specified backoff limit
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
NAME                 CPU(cores)   CPU(%)      MEMORY(bytes)   MEMORY(%)   
nlk8s-ctrl01   1408m        35%         2638Mi          33%         
nlk8s-ctrl02   662m         16%         3622Mi          44%         
nlk8s-ctrl03   500m         12%         3263Mi          41%         
nlk8s-node02    985m         12%         5964Mi          60%         
nlk8s-node03    1979m        24%         7227Mi          73%         
nlk8s-node04    1466m        18%         7932Mi          67%         
nlk8s-node01    <unknown>    <unknown>   <unknown>       <unknown>   
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               thanos-compactor-0                                                677m         577Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                671m         3522Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                663m         4187Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 315m         1660Mi          
kube-system              cilium-7rvww                                                      303m         363Mi           
kube-system              tetragon-mdsn9                                                    288m         551Mi           
velero                   velero-f7fc5f448-h552w                                            249m         314Mi           
kube-system              kube-apiserver-nlk8s-ctrl02                                 215m         1532Mi          
logging                  promtail-br4rf                                                    191m         89Mi            
ingress-nginx            ingress-nginx-controller-8445475547-tk9lm                         130m         137Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                663m         4187Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                671m         3522Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 315m         1660Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 215m         1532Mi          
awx                      my-awx-task-756d768868-bslc2                                      32m          1519Mi          
awx                      my-awx-web-f9c4bb98d-wcn4j                                        10m          1391Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 61m          1080Mi          
logging                  loki-0                                                            119m         853Mi           
monitoring               monitoring-grafana-7d6c5795b8-6cvtn                               14m          689Mi           
monitoring               monitoring-grafana-7d6c5795b8-6rh4q                               14m          687Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
kube-system: CPU=2260m Mem=672Mi
monitoring: CPU=2260m Mem=11184Mi
awx: CPU=2160m Mem=3748Mi
seaweedfs: CPU=1800m Mem=8576Mi
ingress-nginx: CPU=1000m Mem=1024Mi
logging: CPU=850m Mem=2944Mi
argocd: CPU=750m Mem=1664Mi
velero: CPU=550m Mem=832Mi
kubernetes-dashboard: CPU=400m Mem=800Mi
cnpg-system: CPU=150m Mem=384Mi
```

---

## Network & Security

### PodDisruptionBudgets
```
NAMESPACE         NAME                                              MIN AVAILABLE   MAX UNAVAILABLE   ALLOWED DISRUPTIONS   AGE
argocd            argocd-application-controller                     1               N/A               0                     289d
argocd            argocd-applicationset-controller                  1               N/A               0                     289d
argocd            argocd-redis                                      1               N/A               0                     289d
argocd            argocd-repo-server                                1               N/A               1                     289d
argocd            argocd-server                                     1               N/A               1                     289d
awx               awx-postgres-pdb                                  1               N/A               0                     289d
awx               awx-task-pdb                                      1               N/A               0                     289d
awx               awx-web-pdb                                       1               N/A               0                     289d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     289d
kube-system       coredns-pdb                                       1               N/A               1                     289d
kube-system       metrics-server-pdb                                1               N/A               0                     289d
monitoring        monitoring-grafana                                1               N/A               1                     154d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     154d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     154d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     289d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     175d
seaweedfs         seaweedfs-filer-meta-primary                      1               N/A               0                     20d
seaweedfs         seaweedfs-master                                  2               N/A               1                     175d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     175d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   311d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               280d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 288d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                286d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 288d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 288d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   291d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        290d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        287d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        181d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   270d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        275d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        274d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        279d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        290d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        274d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        275d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        292d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        276d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        276d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        291d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   269d
```

---

## Storage

| Metric | Count |
|--------|-------|
| StorageClasses | 10 |
| PersistentVolumes | 25 |
| PersistentVolumeClaims | 23 |

### StorageClasses
```
NAME                                      PROVISIONER                                                     RECLAIMPOLICY   VOLUMEBINDINGMODE   ALLOWVOLUMEEXPANSION   AGE
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   292d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   312d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   289d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   289d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   289d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   289d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   289d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   289d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   289d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   289d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 20 |
| Certificates | 22 |
| ServiceMonitors | 32 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          291d   false
weekly-backup   Enabled   0 3 * * 0   32s          291d   false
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
loki                	logging               	13      	2026-09-10 19:43:22.530590267 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
monitoring          	monitoring            	35      	2026-08-25 22:59:17.970226763 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	20      	2026-09-10 21:38:52.26827163 +0000 UTC 	deployed	seaweedfs-4.44.0                      	4.44       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   291d
awx                      Active   312d
bentopdf                 Active   287d
cert-manager             Active   286d
cilium-secrets           Active   288d
cilium-spire             Active   288d
cnpg-system              Active   20d
default                  Active   313d
echo-server              Active   181d
external-secrets         Active   287d
gatus                    Active   270d
gitlab-agent-k8s-agent   Active   292d
ingress-nginx            Active   311d
kube-node-lease          Active   313d
kube-public              Active   313d
kube-system              Active   313d
kubernetes-dashboard     Active   274d
logging                  Active   286d
monitoring               Active   312d
nfs-provisioner          Active   311d
opentofu-ns              Active   311d
pihole                   Active   292d
production               Active   292d
seaweedfs                Active   276d
synology-csi             Active   289d
velero                   Active   291d
well-known               Active   269d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           291d
argocd                   argocd-notifications-controller                   1/1     1            1           182d
argocd                   argocd-redis                                      1/1     1            1           291d
argocd                   argocd-repo-server                                2/2     2            2           291d
argocd                   argocd-server                                     2/2     2            2           291d
awx                      awx-operator-controller-manager                   1/1     1            1           312d
awx                      my-awx-task                                       1/1     1            1           312d
awx                      my-awx-web                                        1/1     1            1           312d
bentopdf                 bentopdf                                          1/1     1            1           287d
cert-manager             cert-manager                                      1/1     1            1           286d
cert-manager             cert-manager-cainjector                           1/1     1            1           286d
cert-manager             cert-manager-webhook                              1/1     1            1           286d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           20d
echo-server              echo-server                                       1/1     1            1           181d
external-secrets         external-secrets                                  1/1     1            1           287d
external-secrets         external-secrets-cert-controller                  1/1     1            1           287d
external-secrets         external-secrets-webhook                          1/1     1            1           287d
gatus                    gatus                                             1/1     1            1           270d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           292d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           311d
kube-system              cilium-operator                                   1/1     1            1           288d
kube-system              clustermesh-apiserver                             1/1     1            1           280d
kube-system              coredns                                           2/2     2            2           313d
kube-system              hubble-relay                                      1/1     1            1           288d
kube-system              hubble-ui                                         1/1     1            1           288d
kube-system              metrics-server                                    1/1     1            1           312d
kube-system              tetragon-operator                                 1/1     1            1           267d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           274d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           274d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           274d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           274d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           274d
monitoring               bgpalerter                                        1/1     1            1           272d
monitoring               monitoring-grafana                                2/2     2            2           154d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           154d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           154d
monitoring               snmp-exporter                                     1/1     1            1           274d
monitoring               thanos-query                                      2/2     2            2           275d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           311d
pihole                   pihole                                            1/1     1            1           287d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           275d
velero                   velero                                            1/1     1            1           291d
velero                   velero-ui                                         1/1     1            1           291d
well-known               well-known                                        1/1     1            1           269d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     291d
awx            my-awx-postgres-15                                     1/1     312d
cilium-spire   spire-server                                           1/1     288d
logging        loki                                                   1/1     267d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     154d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     154d
monitoring     thanos-compactor                                       1/1     275d
monitoring     thanos-store                                           2/2     275d
seaweedfs      seaweedfs-filer                                        2/2     276d
seaweedfs      seaweedfs-master                                       3/3     276d
seaweedfs      seaweedfs-volume                                       2/2     44d
synology-csi   synology-csi-controller                                1/1     289d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           6         6         6       6            6           <none>                   288d
kube-system    cilium                                7         7         6       7            6           kubernetes.io/os=linux   288d
kube-system    cilium-envoy                          7         7         6       7            6           kubernetes.io/os=linux   288d
kube-system    kube-proxy                            7         7         5       7            5           kubernetes.io/os=linux   27d
kube-system    tetragon                              6         6         6       6            6           <none>                   267d
logging        loki-canary                           3         3         3       3            3           <none>                   275d
logging        promtail                              6         6         6       6            6           <none>                   286d
monitoring     goldpinger                            6         6         6       6            6           <none>                   279d
monitoring     monitoring-prometheus-node-exporter   6         6         6       6            6           kubernetes.io/os=linux   154d
synology-csi   synology-csi-node                     7         7         6       7            6           <none>                   289d
velero         node-agent                            3         3         3       2            3           <none>                   46d
```

---

*Full cluster context dump - v3.1.0*
