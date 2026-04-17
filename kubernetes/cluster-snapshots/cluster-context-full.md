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

**Generated:** 2026-04-17 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | DEGRADED | ⚠️ |
| Unhealthy Pods | 2 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 1367 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.34.2 |
| CNI | Cilium 1.18.4 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 153 |

### Node Details (with Taints & Labels)

#### nlk8s-ctrl01
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 8006952Ki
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
- **CPU:** 8 | **Memory:** 8006752Ki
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
awx                      awx-instance-group-fix-29606580-m8gj8                             0/1   Error       0                75s
awx                      awx-instance-group-fix-29606580-qtdlm                             0/1   Error       0                63s
```

#### Unhealthy Pod Details

**awx/awx-instance-group-fix-29606580-m8gj8:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  75s   default-scheduler  Successfully assigned awx/awx-instance-group-fix-29606580-m8gj8 to nlk8s-node02
  Normal  Pulling    76s   kubelet            Pulling image "bitnami/kubectl:latest"
  Normal  Pulled     74s   kubelet            Successfully pulled image "bitnami/kubectl:latest" in 1.501s (1.501s including waiting). Image size: 78135604 bytes.
  Normal  Created    74s   kubelet            Created container: fix-instance-group
  Normal  Started    74s   kubelet            Started container fix-instance-group
```

**awx/awx-instance-group-fix-29606580-qtdlm:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  64s   default-scheduler  Successfully assigned awx/awx-instance-group-fix-29606580-qtdlm to nlk8s-node02
  Normal  Pulling    64s   kubelet            Pulling image "bitnami/kubectl:latest"
  Normal  Pulled     63s   kubelet            Successfully pulled image "bitnami/kubectl:latest" in 904ms (904ms including waiting). Image size: 78135604 bytes.
  Normal  Created    63s   kubelet            Created container: fix-instance-group
  Normal  Started    63s   kubelet            Started container fix-instance-group
```

### High Restart Pods (>3 restarts)
- awx/awx-operator-controller-manager-f84fc744-drg2t: 8 restarts
- cilium-spire/spire-agent-26mm7: 4 restarts
- cilium-spire/spire-agent-jn2zt: 5 restarts
- cilium-spire/spire-agent-lvrj5: 4 restarts
- cilium-spire/spire-agent-xwbn2: 9 restarts
- cilium-spire/spire-server-0: 4 restarts
- kube-system/cilium-22zgh: 9 restarts
- kube-system/cilium-envoy-cfv8x: 4 restarts
- kube-system/cilium-envoy-mmfnj: 9 restarts
- kube-system/cilium-gz5mp: 4 restarts
- kube-system/cilium-operator-6b94496fcd-qwll4: 10 restarts
- kube-system/etcd-nlk8s-ctrl01: 12 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 758 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 57 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 95 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 31 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 81 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 31 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 27 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 27 restarts
- kube-system/tetragon-878gv: 4 restarts
- kube-system/tetragon-mdsn9: 18 restarts
- kube-system/tetragon-tbcc7: 4 restarts
- kube-system/tetragon-vbs6v: 8 restarts
- logging/loki-0: 45 restarts
- logging/promtail-hp5sc: 4 restarts
- monitoring/bgpalerter-596d7b756b-dkn62: 7 restarts
- monitoring/goldpinger-4fvxd: 10 restarts
- monitoring/goldpinger-b44g9: 6 restarts
- monitoring/goldpinger-cjzc4: 5 restarts
- monitoring/goldpinger-f72lw: 5 restarts
- monitoring/goldpinger-qs5xt: 5 restarts
- monitoring/goldpinger-vtfpx: 7 restarts
- monitoring/monitoring-grafana-9d45cc6d4-k2kh7: 5 restarts
- monitoring/monitoring-grafana-9d45cc6d4-lbrsf: 9 restarts
- seaweedfs/seaweedfs-volume-1: 8 restarts
- synology-csi/synology-csi-node-kxrjb: 8 restarts
- synology-csi/synology-csi-node-l72f8: 4 restarts
- synology-csi/synology-csi-node-ptwb8: 4 restarts
- synology-csi/synology-csi-node-zch7n: 18 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON                 OBJECT                                  MESSAGE
awx           56m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606525     Job has reached the specified backoff limit
awx           51m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606530     Job has reached the specified backoff limit
awx           46m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606535     Job has reached the specified backoff limit
awx           41m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606540     Job has reached the specified backoff limit
awx           36m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606545     Job has reached the specified backoff limit
awx           31m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606550     Job has reached the specified backoff limit
awx           26m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606555     Job has reached the specified backoff limit
awx           21m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606560     Job has reached the specified backoff limit
kube-system   20m         Warning   Unhealthy              pod/kube-apiserver-nlk8s-ctrl01   Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system   18m         Warning   Unhealthy              pod/etcd-nlk8s-ctrl01             Readiness probe failed: HTTP probe failed with statuscode: 503
kube-system   18m         Warning   Unhealthy              pod/etcd-nlk8s-ctrl01             Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
awx           16m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606565     Job has reached the specified backoff limit
awx           11m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606570     Job has reached the specified backoff limit
awx           5m54s       Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29606575     Job has reached the specified backoff limit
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
nlk8s-ctrl01   1473m        36%      2469Mi          31%         
nlk8s-ctrl02   1358m        33%      2915Mi          36%         
nlk8s-ctrl03   312m         7%       2933Mi          37%         
nlk8s-node01    573m         7%       4300Mi          54%         
nlk8s-node02    264m         3%       3503Mi          44%         
nlk8s-node03    399m         4%       5336Mi          68%         
nlk8s-node04    612m         7%       4437Mi          56%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              tetragon-mdsn9                                                    371m         516Mi           
kube-system              kube-apiserver-nlk8s-ctrl02                                 323m         1270Mi          
kube-system              cilium-mvsq5                                                      263m         269Mi           
kube-system              etcd-nlk8s-ctrl02                                           223m         127Mi           
logging                  promtail-br4rf                                                    199m         81Mi            
kube-system              cilium-22zgh                                                      160m         293Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                144m         1208Mi          
kube-system              tetragon-vbs6v                                                    113m         154Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                112m         1293Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 111m         1499Mi          
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
awx                      my-awx-task-756d768868-k9sdd                                      24m          1692Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 111m         1499Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                112m         1293Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 323m         1270Mi          
awx                      my-awx-web-7b5c595b4b-pg7v7                                       6m           1258Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                144m         1208Mi          
logging                  loki-0                                                            95m          1113Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 86m          883Mi           
monitoring               monitoring-grafana-9d45cc6d4-k2kh7                                21m          694Mi           
monitoring               monitoring-grafana-9d45cc6d4-lbrsf                                10m          679Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
monitoring: CPU=2120m Mem=7600Mi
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
argocd            argocd-application-controller                     1               N/A               0                     140d
argocd            argocd-applicationset-controller                  1               N/A               0                     140d
argocd            argocd-redis                                      1               N/A               0                     140d
argocd            argocd-repo-server                                1               N/A               1                     140d
argocd            argocd-server                                     1               N/A               1                     140d
awx               awx-postgres-pdb                                  1               N/A               0                     140d
awx               awx-task-pdb                                      1               N/A               0                     140d
awx               awx-web-pdb                                       1               N/A               0                     140d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     140d
kube-system       coredns-pdb                                       1               N/A               1                     140d
kube-system       metrics-server-pdb                                1               N/A               0                     140d
monitoring        monitoring-grafana                                1               N/A               1                     5d13h
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     5d13h
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     5d13h
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     140d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     26d
seaweedfs         seaweedfs-master                                  2               N/A               1                     26d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     26d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   162d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               131d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 139d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                137d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 139d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 139d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   142d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        141d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        138d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        32d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   121d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        126d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        125d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        130d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        141d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        125d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        126d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        143d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        127d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        127d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        142d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   120d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   143d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   163d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   140d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   140d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   140d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   140d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   140d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   140d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   140d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   140d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 14 |
| Certificates | 12 |
| ServiceMonitors | 26 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   61m          142d   
weekly-backup   Enabled   0 3 * * 0   5d           142d   
```

### Recent Backups (last 5)
```
daily-backup-20260417020036    61m
daily-backup-20260406020022    24s
daily-backup-20260407020023    24s
daily-backup-20260412020029    24s
daily-backup-20260411020028    24s
```

---

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	9       	2026-03-15 17:16:45.748376325 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	20      	2025-12-12 16:06:57.516153767 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets    	external-secrets      	2       	2025-12-16 13:20:23.175188029 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	10      	2026-04-07 15:29:48.999766898 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent           	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	11      	2026-03-18 12:53:15.398191575 +0000 UTC	deployed	loki-6.46.0                           	3.5.7      
monitoring          	monitoring            	1       	2026-04-11 13:19:46.477245766 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	4       	2026-03-24 23:55:06.526656769 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   142d
awx                      Active   163d
bentopdf                 Active   138d
cert-manager             Active   137d
cilium-secrets           Active   139d
cilium-spire             Active   139d
default                  Active   164d
echo-server              Active   32d
external-secrets         Active   138d
gatus                    Active   121d
gitlab-agent-k8s-agent   Active   143d
ingress-nginx            Active   162d
kube-node-lease          Active   164d
kube-public              Active   164d
kube-system              Active   164d
kubernetes-dashboard     Active   125d
logging                  Active   137d
monitoring               Active   163d
nfs-provisioner          Active   162d
opentofu-ns              Active   162d
pihole                   Active   143d
production               Active   143d
seaweedfs                Active   127d
synology-csi             Active   140d
velero                   Active   142d
well-known               Active   120d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           142d
argocd                   argocd-notifications-controller                   1/1     1            1           33d
argocd                   argocd-redis                                      1/1     1            1           142d
argocd                   argocd-repo-server                                2/2     2            2           142d
argocd                   argocd-server                                     2/2     2            2           142d
awx                      awx-operator-controller-manager                   1/1     1            1           163d
awx                      my-awx-task                                       1/1     1            1           163d
awx                      my-awx-web                                        1/1     1            1           163d
bentopdf                 bentopdf                                          1/1     1            1           138d
cert-manager             cert-manager                                      1/1     1            1           137d
cert-manager             cert-manager-cainjector                           1/1     1            1           137d
cert-manager             cert-manager-webhook                              1/1     1            1           137d
echo-server              echo-server                                       1/1     1            1           32d
external-secrets         external-secrets                                  1/1     1            1           138d
external-secrets         external-secrets-cert-controller                  1/1     1            1           138d
external-secrets         external-secrets-webhook                          1/1     1            1           138d
gatus                    gatus                                             1/1     1            1           121d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           143d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           162d
kube-system              cilium-operator                                   1/1     1            1           139d
kube-system              clustermesh-apiserver                             1/1     1            1           131d
kube-system              coredns                                           2/2     2            2           164d
kube-system              hubble-relay                                      1/1     1            1           139d
kube-system              hubble-ui                                         1/1     1            1           139d
kube-system              metrics-server                                    1/1     1            1           163d
kube-system              tetragon-operator                                 1/1     1            1           118d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           125d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           125d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           125d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           125d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           125d
monitoring               bgpalerter                                        1/1     1            1           123d
monitoring               monitoring-grafana                                2/2     2            2           5d13h
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           5d13h
monitoring               monitoring-kube-state-metrics                     1/1     1            1           5d13h
monitoring               snmp-exporter                                     1/1     1            1           125d
monitoring               thanos-query                                      2/2     2            2           126d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           162d
pihole                   pihole                                            1/1     1            1           138d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           126d
velero                   velero                                            1/1     1            1           142d
velero                   velero-ui                                         1/1     1            1           142d
well-known               well-known                                        1/1     1            1           120d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     142d
awx            my-awx-postgres-15                                     1/1     163d
cilium-spire   spire-server                                           1/1     139d
logging        loki                                                   1/1     118d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     5d13h
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     5d13h
monitoring     thanos-compactor                                       1/1     126d
monitoring     thanos-store                                           2/2     126d
seaweedfs      seaweedfs-filer                                        2/2     127d
seaweedfs      seaweedfs-master                                       3/3     127d
seaweedfs      seaweedfs-volume                                       2/2     127d
synology-csi   synology-csi-controller                                1/1     140d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   139d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   139d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   139d
kube-system    tetragon                              7         7         7       7            7           <none>                   118d
logging        loki-canary                           4         4         4       4            4           <none>                   126d
logging        promtail                              7         7         7       7            7           <none>                   137d
monitoring     goldpinger                            7         7         7       7            7           <none>                   130d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   5d13h
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   140d
velero         velero-node-agent                     4         4         4       4            4           <none>                   142d
```

---

*Full cluster context dump - v3.1.0*
