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

**Generated:** 2026-06-25 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 2853 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.34.2 |
| CNI | Cilium 1.18.4 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 151 |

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
- **CPU:** 8 | **Memory:** 8005716Ki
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
- argocd/argocd-server-64dd47d8bf-mcx86: 8 restarts
- awx/awx-operator-controller-manager-f84fc744-czzgj: 12 restarts
- cilium-spire/spire-agent-26mm7: 6 restarts
- cilium-spire/spire-agent-9whrn: 5 restarts
- cilium-spire/spire-agent-jn2zt: 5 restarts
- cilium-spire/spire-agent-lvrj5: 7 restarts
- cilium-spire/spire-agent-xwbn2: 9 restarts
- gitlab-agent-k8s-agent/k8s-agent-gitlab-agent-v2-5497c74f89-5ntt6: 6 restarts
- kube-system/cilium-22zgh: 9 restarts
- kube-system/cilium-envoy-cfv8x: 7 restarts
- kube-system/cilium-envoy-mmfnj: 9 restarts
- kube-system/cilium-gz5mp: 7 restarts
- kube-system/cilium-operator-6b94496fcd-qwll4: 42 restarts
- kube-system/clustermesh-apiserver-55b4c7cf6d-ltjjr: 6 restarts
- kube-system/etcd-nlk8s-ctrl01: 64 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 1991 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 58 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 102 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 34 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 87 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 36 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 32 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 34 restarts
- kube-system/tetragon-75hdg: 4 restarts
- kube-system/tetragon-878gv: 4 restarts
- kube-system/tetragon-mdsn9: 18 restarts
- kube-system/tetragon-tbcc7: 4 restarts
- kube-system/tetragon-vbs6v: 14 restarts
- kubernetes-dashboard/kubernetes-dashboard-kong-5c7f96dd9b-p5nq5: 6 restarts
- logging/loki-0: 75 restarts
- logging/promtail-hp5sc: 7 restarts
- monitoring/bgpalerter-596d7b756b-kngvb: 17 restarts
- monitoring/goldpinger-4fvxd: 10 restarts
- monitoring/goldpinger-b44g9: 6 restarts
- monitoring/goldpinger-cjzc4: 5 restarts
- monitoring/goldpinger-f72lw: 23 restarts
- monitoring/goldpinger-qs5xt: 14 restarts
- monitoring/goldpinger-vtfpx: 10 restarts
- monitoring/monitoring-grafana-b54c68dbb-6crtt: 8 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 12 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 6 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-1: 4 restarts
- monitoring/thanos-compactor-0: 8 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b4956tbkr4: 12 restarts
- synology-csi/synology-csi-node-577mq: 4 restarts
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
NAMESPACE                LAST SEEN   TYPE      REASON              OBJECT                                                                MESSAGE
kube-system              48m         Warning   Unhealthy           pod/kube-apiserver-nlk8s-ctrl03                                 Readiness probe failed: HTTP probe failed with statuscode: 500
default                  26m         Warning   SystemOOM           node/nlk8s-node01                                                System OOM encountered, victim process: weed, pid: 3029747
seaweedfs                26m         Warning   Unhealthy           pod/seaweedfs-filer-0                                                 Readiness probe failed: Get "http://10.0.2.198:8888/": read tcp 10.0.2.76:57930->10.0.2.198:8888: read: connection reset by peer
seaweedfs                25m         Warning   Unhealthy           pod/seaweedfs-filer-0                                                 Readiness probe failed: Get "http://10.0.2.198:8888/": read tcp 10.0.2.76:52314->10.0.2.198:8888: read: connection reset by peer
default                  25m         Warning   SystemOOM           node/nlk8s-node01                                                System OOM encountered, victim process: weed, pid: 3091300
default                  25m         Warning   SystemOOM           node/nlk8s-node01                                                System OOM encountered, victim process: grafana, pid: 3024767
default                  25m         Warning   SystemOOM           node/nlk8s-node01                                                System OOM encountered, victim process: nginx, pid: 2878897
default                  24m         Warning   SystemOOM           node/nlk8s-node01                                                System OOM encountered, victim process: agentk_linux_am, pid: 2890107
default                  24m         Warning   SystemOOM           node/nlk8s-node01                                                System OOM encountered, victim process: awx-manage, pid: 1115270
default                  24m         Warning   SystemOOM           node/nlk8s-node01                                                System OOM encountered, victim process: python, pid: 3024828
monitoring               24m         Warning   Failed              pod/monitoring-grafana-b54c68dbb-6crtt                                Error: failed to sync secret cache: timed out waiting for the condition
monitoring               24m         Warning   Unhealthy           pod/goldpinger-f72lw                                                  Readiness probe failed: Get "http://10.0.2.38:8080/healthz": read tcp 10.0.2.76:54080->10.0.2.38:8080: read: connection reset by peer
argocd                   24m         Warning   Unhealthy           pod/argocd-server-64dd47d8bf-mcx86                                    Readiness probe failed: Get "http://10.0.2.219:8080/healthz": dial tcp 10.0.2.219:8080: connect: connection refused
default                  24m         Warning   SystemOOM           node/nlk8s-node01                                                System OOM encountered, victim process: python, pid: 3024736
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

1/- **Deployment: velero** (1) → Svc:velero-ui (NodePort) → Ingress:velero.example.net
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
nlk8s-ctrl01   1366m        34%      3067Mi          39%         
nlk8s-ctrl02   1564m        39%      2937Mi          36%         
nlk8s-ctrl03   283m         7%       2764Mi          35%         
nlk8s-node01    317m         3%       6731Mi          86%         
nlk8s-node02    583m         7%       5008Mi          64%         
nlk8s-node03    201m         2%       3081Mi          39%         
nlk8s-node04    1252m        15%      5287Mi          67%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 372m         1216Mi          
kube-system              etcd-nlk8s-ctrl02                                           230m         147Mi           
kube-system              tetragon-mdsn9                                                    223m         544Mi           
logging                  promtail-5jr9j                                                    199m         78Mi            
kube-system              kube-apiserver-nlk8s-ctrl03                                 192m         1380Mi          
kube-system              cilium-22zgh                                                      176m         279Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                149m         1651Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                126m         1540Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 112m         1392Mi          
kube-system              cilium-kghrg                                                      98m          300Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
logging                  loki-0                                                            69m          2170Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                149m         1651Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                126m         1540Mi          
awx                      my-awx-task-756d768868-k9sdd                                      18m          1516Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 112m         1392Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 192m         1380Mi          
seaweedfs                seaweedfs-filer-1                                                 32m          1346Mi          
awx                      my-awx-web-7b5c595b4b-ktm8t                                       6m           1328Mi          
seaweedfs                seaweedfs-filer-0                                                 17m          1248Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 372m         1216Mi          
Metrics server not available
```

### Resource Requests/Limits Summary
```
monitoring: CPU=2160m Mem=7856Mi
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
argocd            argocd-application-controller                     1               N/A               0                     209d
argocd            argocd-applicationset-controller                  1               N/A               0                     209d
argocd            argocd-redis                                      1               N/A               0                     209d
argocd            argocd-repo-server                                1               N/A               1                     209d
argocd            argocd-server                                     1               N/A               1                     209d
awx               awx-postgres-pdb                                  1               N/A               0                     209d
awx               awx-task-pdb                                      1               N/A               0                     209d
awx               awx-web-pdb                                       1               N/A               0                     209d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     209d
kube-system       coredns-pdb                                       1               N/A               1                     209d
kube-system       metrics-server-pdb                                1               N/A               0                     209d
monitoring        monitoring-grafana                                1               N/A               1                     74d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     74d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     74d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     209d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     95d
seaweedfs         seaweedfs-master                                  2               N/A               1                     95d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     95d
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
| ClusterIP | 70 |
| NodePort | 6 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   231d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               200d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 208d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                206d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 208d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 208d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   211d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        210d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        207d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        101d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   190d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        195d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        194d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        199d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        210d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        194d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        195d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        212d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        196d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        196d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        211d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   189d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   212d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   232d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   209d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   209d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   209d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   209d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   209d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   209d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   209d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   209d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 15 |
| Certificates | 17 |
| ServiceMonitors | 26 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          211d   
weekly-backup   Enabled   0 3 * * 0   4d           211d   
```

### Recent Backups (last 5)
```
daily-backup-20260621020047    4d1h
weekly-backup-20260621030048   4d
daily-backup-20260622020049    3d1h
daily-backup-20260623020050    2d1h
daily-backup-20260624020051    25h
```

---

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	9       	2026-03-15 17:16:45.748376325 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	20      	2025-12-12 16:06:57.516153767 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets    	external-secrets      	2       	2025-12-16 13:20:23.175188029 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	11      	2026-06-24 20:11:35.381051147 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent           	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	11      	2026-03-18 12:53:15.398191575 +0000 UTC	deployed	loki-6.46.0                           	3.5.7      
monitoring          	monitoring            	12      	2026-06-24 19:18:59.33550878 +0000 UTC 	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	6       	2026-06-24 19:47:58.277449105 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   211d
awx                      Active   232d
bentopdf                 Active   207d
cert-manager             Active   206d
cilium-secrets           Active   208d
cilium-spire             Active   208d
default                  Active   233d
echo-server              Active   101d
external-secrets         Active   207d
gatus                    Active   190d
gitlab-agent-k8s-agent   Active   212d
ingress-nginx            Active   231d
kube-node-lease          Active   233d
kube-public              Active   233d
kube-system              Active   233d
kubernetes-dashboard     Active   194d
logging                  Active   206d
monitoring               Active   232d
nfs-provisioner          Active   231d
opentofu-ns              Active   231d
pihole                   Active   212d
production               Active   212d
seaweedfs                Active   196d
synology-csi             Active   209d
velero                   Active   211d
well-known               Active   189d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           211d
argocd                   argocd-notifications-controller                   1/1     1            1           102d
argocd                   argocd-redis                                      1/1     1            1           211d
argocd                   argocd-repo-server                                2/2     2            2           211d
argocd                   argocd-server                                     2/2     2            2           211d
awx                      awx-operator-controller-manager                   1/1     1            1           232d
awx                      my-awx-task                                       1/1     1            1           232d
awx                      my-awx-web                                        1/1     1            1           232d
bentopdf                 bentopdf                                          1/1     1            1           207d
cert-manager             cert-manager                                      1/1     1            1           206d
cert-manager             cert-manager-cainjector                           1/1     1            1           206d
cert-manager             cert-manager-webhook                              1/1     1            1           206d
echo-server              echo-server                                       1/1     1            1           101d
external-secrets         external-secrets                                  1/1     1            1           207d
external-secrets         external-secrets-cert-controller                  1/1     1            1           207d
external-secrets         external-secrets-webhook                          1/1     1            1           207d
gatus                    gatus                                             1/1     1            1           190d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           212d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           231d
kube-system              cilium-operator                                   1/1     1            1           208d
kube-system              clustermesh-apiserver                             1/1     1            1           200d
kube-system              coredns                                           2/2     2            2           233d
kube-system              hubble-relay                                      1/1     1            1           208d
kube-system              hubble-ui                                         1/1     1            1           208d
kube-system              metrics-server                                    1/1     1            1           232d
kube-system              tetragon-operator                                 1/1     1            1           187d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           194d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           194d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           194d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           194d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           194d
monitoring               bgpalerter                                        1/1     1            1           192d
monitoring               monitoring-grafana                                2/2     2            2           74d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           74d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           74d
monitoring               snmp-exporter                                     1/1     1            1           194d
monitoring               thanos-query                                      2/2     2            2           195d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           231d
pihole                   pihole                                            1/1     1            1           207d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           195d
velero                   velero                                            1/1     1            1           211d
velero                   velero-ui                                         1/1     1            1           211d
well-known               well-known                                        1/1     1            1           189d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     211d
awx            my-awx-postgres-15                                     1/1     232d
cilium-spire   spire-server                                           1/1     208d
logging        loki                                                   1/1     187d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     74d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     74d
monitoring     thanos-compactor                                       1/1     195d
monitoring     thanos-store                                           2/2     195d
seaweedfs      seaweedfs-filer                                        2/2     196d
seaweedfs      seaweedfs-master                                       3/3     196d
seaweedfs      seaweedfs-volume                                       2/2     196d
synology-csi   synology-csi-controller                                1/1     209d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   208d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   208d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   208d
kube-system    tetragon                              7         7         7       7            7           <none>                   187d
logging        loki-canary                           4         4         4       4            4           <none>                   195d
logging        promtail                              7         7         7       7            7           <none>                   206d
monitoring     goldpinger                            7         7         7       7            7           <none>                   199d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   74d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   209d
velero         velero-node-agent                     4         4         4       4            4           <none>                   211d
```

---

*Full cluster context dump - v3.1.0*
