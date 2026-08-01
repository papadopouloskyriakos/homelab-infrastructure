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

**Generated:** 2026-08-01 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 3172 | ⚠️ |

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
_None - all pods are Running or Completed_

### High Restart Pods (>3 restarts)
- argocd/argocd-repo-server-7dfc645f84-qxz64: 5 restarts
- argocd/argocd-server-64dd47d8bf-fkr26: 35 restarts
- awx/awx-operator-controller-manager-6ffdf98f6-hwvqf: 19 restarts
- cilium-spire/spire-agent-49g4h: 28 restarts
- cilium-spire/spire-agent-mdslp: 8 restarts
- cilium-spire/spire-server-0: 17 restarts
- gitlab-agent-k8s-agent/k8s-agent-gitlab-agent-v2-8c85f5d4b-ng8lb: 24 restarts
- ingress-nginx/ingress-nginx-controller-8445475547-mxdrc: 30 restarts
- kube-system/cilium-operator-6cdbfb68d7-z6v2x: 6 restarts
- kube-system/clustermesh-apiserver-6c96779765-rmrzt: 42 restarts
- kube-system/etcd-nlk8s-ctrl01: 64 restarts
- kube-system/hubble-ui-6bb97d8894-nnkx5: 21 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 1996 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 58 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 108 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 37 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 93 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 37 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 35 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 39 restarts
- kube-system/tetragon-75hdg: 6 restarts
- kube-system/tetragon-878gv: 4 restarts
- kube-system/tetragon-mdsn9: 18 restarts
- kube-system/tetragon-tbcc7: 4 restarts
- kube-system/tetragon-vbs6v: 14 restarts
- kubernetes-dashboard/kubernetes-dashboard-kong-5c7f96dd9b-fgxd9: 14 restarts
- logging/promtail-hp5sc: 7 restarts
- logging/promtail-ng69s: 4 restarts
- monitoring/goldpinger-25hf5: 44 restarts
- monitoring/goldpinger-6dj9l: 25 restarts
- monitoring/goldpinger-n2fzm: 8 restarts
- monitoring/goldpinger-zxtb9: 6 restarts
- monitoring/monitoring-kube-prometheus-operator-67d8d4c647-5955s: 38 restarts
- monitoring/monitoring-kube-state-metrics-75f9fff55b-6cc8x: 7 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 174 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 7 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 42 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-0: 14 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b4956jjmld: 50 restarts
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
NAMESPACE                LAST SEEN   TYPE      REASON         OBJECT                                                                MESSAGE
kube-system              29m         Warning   Unhealthy      pod/etcd-nlk8s-ctrl01                                           Readiness probe failed: HTTP probe failed with statuscode: 503
kube-system              21m         Warning   Unhealthy      pod/kube-apiserver-nlk8s-ctrl01                                 Liveness probe failed: HTTP probe failed with statuscode: 500
seaweedfs                19m         Warning   Unhealthy      pod/seaweedfs-volume-0                                                Liveness probe failed: HTTP probe failed with statuscode: 503
seaweedfs                19m         Warning   Unhealthy      pod/seaweedfs-volume-1                                                Readiness probe failed: HTTP probe failed with statuscode: 503
seaweedfs                19m         Warning   Unhealthy      pod/seaweedfs-volume-1                                                Readiness probe failed: Get "http://10.0.3.201:8080/healthz": dial tcp 10.0.3.201:8080: connect: connection refused
seaweedfs                18m         Warning   Unhealthy      pod/seaweedfs-volume-0                                                Readiness probe failed: HTTP probe failed with statuscode: 503
seaweedfs                17m         Warning   Unhealthy      pod/seaweedfs-volume-0                                                Readiness probe failed: Get "http://10.0.6.11:8080/healthz": dial tcp 10.0.6.11:8080: connect: connection refused
logging                  17m         Warning   Unhealthy      pod/promtail-94tkz                                                    Readiness probe failed: Get "http://10.0.3.70:3101/ready": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system              16m         Warning   Unhealthy      pod/clustermesh-apiserver-6c96779765-rmrzt                            Readiness probe failed: Get "http://10.0.3.232:9881/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
argocd                   16m         Warning   Unhealthy      pod/argocd-server-64dd47d8bf-fkr26                                    Readiness probe failed: Get "http://10.0.3.114:8080/healthz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system              16m         Warning   Unhealthy      pod/clustermesh-apiserver-6c96779765-rmrzt                            Readiness probe failed: Get "http://10.0.3.232:9880/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring               16m         Warning   Unhealthy      pod/monitoring-kube-prometheus-operator-67d8d4c647-5955s              Readiness probe failed: Get "https://10.0.3.94:10250/healthz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
cilium-spire             16m         Warning   Unhealthy      pod/spire-agent-49g4h                                                 Readiness probe failed: Get "http://10.0.X.X:4251/ready": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
logging                  16m         Warning   Unhealthy      pod/loki-canary-n69w2                                                 Readiness probe failed: Get "http://10.0.3.154:3500/metrics": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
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
nlk8s-ctrl01   1188m        29%      3272Mi          41%         
nlk8s-ctrl02   1455m        36%      3346Mi          41%         
nlk8s-ctrl03   322m         8%       3147Mi          40%         
nlk8s-node01    348m         4%       4961Mi          63%         
nlk8s-node02    960m         12%      5003Mi          63%         
nlk8s-node03    816m         10%      6753Mi          86%         
nlk8s-node04    942m         11%      5178Mi          66%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                519m         1701Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 474m         1492Mi          
seaweedfs                seaweedfs-volume-1                                                295m         921Mi           
kube-system              tetragon-mdsn9                                                    272m         653Mi           
kube-system              etcd-nlk8s-ctrl02                                           261m         147Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                227m         1676Mi          
kube-system              cilium-64v2f                                                      211m         197Mi           
seaweedfs                seaweedfs-volume-0                                                202m         1097Mi          
logging                  promtail-5jr9j                                                    198m         84Mi            
seaweedfs                seaweedfs-filer-1                                                 161m         1854Mi          
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
seaweedfs                seaweedfs-filer-1                                                 161m         1854Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                519m         1701Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                227m         1676Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 143m         1595Mi          
awx                      my-awx-task-756d768868-k9sdd                                      22m          1510Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 474m         1492Mi          
awx                      my-awx-web-55ccb47b58-m95v8                                       8m           1413Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 133m         1392Mi          
seaweedfs                seaweedfs-volume-0                                                202m         1097Mi          
seaweedfs                seaweedfs-volume-1                                                295m         921Mi           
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
argocd            argocd-application-controller                     1               N/A               0                     246d
argocd            argocd-applicationset-controller                  1               N/A               0                     246d
argocd            argocd-redis                                      1               N/A               0                     246d
argocd            argocd-repo-server                                1               N/A               1                     246d
argocd            argocd-server                                     1               N/A               1                     246d
awx               awx-postgres-pdb                                  1               N/A               0                     246d
awx               awx-task-pdb                                      1               N/A               0                     246d
awx               awx-web-pdb                                       1               N/A               0                     246d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     246d
kube-system       coredns-pdb                                       1               N/A               1                     246d
kube-system       metrics-server-pdb                                1               N/A               0                     246d
monitoring        monitoring-grafana                                1               N/A               1                     111d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     111d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     111d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     246d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     132d
seaweedfs         seaweedfs-master                                  2               N/A               1                     132d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     132d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   268d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               237d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 245d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                243d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 245d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 245d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   248d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        247d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        244d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        138d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   227d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        232d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        231d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        236d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        247d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        231d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        232d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        249d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        233d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        233d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        248d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   226d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   249d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   269d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   246d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   246d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   246d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   246d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   246d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   246d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   246d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   246d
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
daily-backup    Enabled   0 2 * * *   61m          248d   true
weekly-backup   Enabled   0 3 * * 0   6d           248d   true
```

### Recent Backups (last 5)
```
NAME                          AGE
verify-after-2090-fix         32h
daily-backup-20260801020015   61m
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
seaweedfs           	seaweedfs             	14      	2026-07-30 23:07:34.043879934 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   248d
awx                      Active   269d
bentopdf                 Active   244d
cert-manager             Active   243d
cilium-secrets           Active   245d
cilium-spire             Active   245d
default                  Active   270d
echo-server              Active   138d
external-secrets         Active   244d
gatus                    Active   227d
gitlab-agent-k8s-agent   Active   249d
ingress-nginx            Active   268d
kube-node-lease          Active   270d
kube-public              Active   270d
kube-system              Active   270d
kubernetes-dashboard     Active   231d
logging                  Active   243d
monitoring               Active   269d
nfs-provisioner          Active   268d
opentofu-ns              Active   268d
pihole                   Active   249d
production               Active   249d
seaweedfs                Active   233d
synology-csi             Active   246d
velero                   Active   248d
well-known               Active   226d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           248d
argocd                   argocd-notifications-controller                   1/1     1            1           139d
argocd                   argocd-redis                                      1/1     1            1           248d
argocd                   argocd-repo-server                                2/2     2            2           248d
argocd                   argocd-server                                     2/2     2            2           248d
awx                      awx-operator-controller-manager                   1/1     1            1           269d
awx                      my-awx-task                                       1/1     1            1           269d
awx                      my-awx-web                                        1/1     1            1           269d
bentopdf                 bentopdf                                          1/1     1            1           244d
cert-manager             cert-manager                                      1/1     1            1           243d
cert-manager             cert-manager-cainjector                           1/1     1            1           243d
cert-manager             cert-manager-webhook                              1/1     1            1           243d
echo-server              echo-server                                       1/1     1            1           138d
external-secrets         external-secrets                                  1/1     1            1           244d
external-secrets         external-secrets-cert-controller                  1/1     1            1           244d
external-secrets         external-secrets-webhook                          1/1     1            1           244d
gatus                    gatus                                             1/1     1            1           227d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           249d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           268d
kube-system              cilium-operator                                   1/1     1            1           245d
kube-system              clustermesh-apiserver                             1/1     1            1           237d
kube-system              coredns                                           2/2     2            2           270d
kube-system              hubble-relay                                      1/1     1            1           245d
kube-system              hubble-ui                                         1/1     1            1           245d
kube-system              metrics-server                                    1/1     1            1           269d
kube-system              tetragon-operator                                 1/1     1            1           224d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           231d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           231d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           231d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           231d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           231d
monitoring               bgpalerter                                        1/1     1            1           229d
monitoring               monitoring-grafana                                2/2     2            2           111d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           111d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           111d
monitoring               snmp-exporter                                     1/1     1            1           231d
monitoring               thanos-query                                      2/2     2            2           232d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           268d
pihole                   pihole                                            1/1     1            1           244d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           232d
velero                   velero                                            1/1     1            1           248d
velero                   velero-ui                                         1/1     1            1           248d
well-known               well-known                                        1/1     1            1           226d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     248d
awx            my-awx-postgres-15                                     1/1     269d
cilium-spire   spire-server                                           1/1     245d
logging        loki                                                   1/1     224d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     111d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     111d
monitoring     thanos-compactor                                       1/1     232d
monitoring     thanos-store                                           2/2     232d
seaweedfs      seaweedfs-filer                                        2/2     233d
seaweedfs      seaweedfs-master                                       3/3     233d
seaweedfs      seaweedfs-volume                                       2/2     35h
synology-csi   synology-csi-controller                                1/1     246d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   245d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   245d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   245d
kube-system    tetragon                              7         7         7       7            7           <none>                   224d
logging        loki-canary                           4         4         4       4            4           <none>                   232d
logging        promtail                              7         7         7       7            7           <none>                   243d
monitoring     goldpinger                            7         7         7       7            7           <none>                   236d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   111d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   246d
velero         node-agent                            4         4         4       4            4           <none>                   3d13h
```

---

*Full cluster context dump - v3.1.0*
