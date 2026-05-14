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

**Generated:** 2026-05-14 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 2238 | ⚠️ |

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
- **CPU:** 4 | **Memory:** 4934956Ki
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
- **CPU:** 8 | **Memory:** 5974100Ki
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
- awx/awx-operator-controller-manager-f84fc744-drg2t: 10 restarts
- cilium-spire/spire-agent-26mm7: 5 restarts
- cilium-spire/spire-agent-jn2zt: 5 restarts
- cilium-spire/spire-agent-lvrj5: 6 restarts
- cilium-spire/spire-agent-xwbn2: 9 restarts
- kube-system/cilium-22zgh: 9 restarts
- kube-system/cilium-envoy-cfv8x: 6 restarts
- kube-system/cilium-envoy-mmfnj: 9 restarts
- kube-system/cilium-gz5mp: 6 restarts
- kube-system/cilium-operator-6b94496fcd-qwll4: 27 restarts
- kube-system/etcd-nlk8s-ctrl01: 63 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 1497 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 58 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 98 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 34 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 86 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 34 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 29 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 31 restarts
- kube-system/tetragon-75hdg: 4 restarts
- kube-system/tetragon-878gv: 4 restarts
- kube-system/tetragon-mdsn9: 18 restarts
- kube-system/tetragon-tbcc7: 4 restarts
- kube-system/tetragon-vbs6v: 12 restarts
- logging/loki-0: 75 restarts
- logging/promtail-hp5sc: 6 restarts
- monitoring/bgpalerter-596d7b756b-kngvb: 8 restarts
- monitoring/goldpinger-4fvxd: 10 restarts
- monitoring/goldpinger-b44g9: 6 restarts
- monitoring/goldpinger-cjzc4: 5 restarts
- monitoring/goldpinger-f72lw: 8 restarts
- monitoring/goldpinger-qs5xt: 5 restarts
- monitoring/goldpinger-vtfpx: 9 restarts
- monitoring/monitoring-grafana-9d45cc6d4-l558l: 66 restarts
- monitoring/monitoring-grafana-9d45cc6d4-lbrsf: 162 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 4 restarts
- monitoring/thanos-compactor-0: 7 restarts
- seaweedfs/seaweedfs-volume-1: 14 restarts
- synology-csi/synology-csi-node-577mq: 4 restarts
- synology-csi/synology-csi-node-kxrjb: 12 restarts
- synology-csi/synology-csi-node-l72f8: 4 restarts
- synology-csi/synology-csi-node-ptwb8: 4 restarts
- synology-csi/synology-csi-node-zch7n: 18 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON      OBJECT                                   MESSAGE
kube-system   39m         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01    Liveness probe failed: HTTP probe failed with statuscode: 500
monitoring    20m         Warning   BackOff     pod/monitoring-grafana-9d45cc6d4-l558l   Back-off restarting failed container grafana-sc-dashboard in pod monitoring-grafana-9d45cc6d4-l558l_monitoring(fad699e0-3b5e-4ada-a6ca-b704a61c9756)
monitoring    20m         Warning   BackOff     pod/monitoring-grafana-9d45cc6d4-l558l   Back-off restarting failed container grafana-sc-datasources in pod monitoring-grafana-9d45cc6d4-l558l_monitoring(fad699e0-3b5e-4ada-a6ca-b704a61c9756)
kube-system   12m         Warning   Unhealthy   pod/etcd-nlk8s-ctrl01              Readiness probe failed: HTTP probe failed with statuscode: 503
kube-system   10m         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01    Readiness probe failed: Get "https://10.0.X.X:6443/readyz": dial tcp 10.0.X.X:6443: connect: connection refused
kube-system   18s         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01    Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system   2s          Warning   Unhealthy   pod/etcd-nlk8s-ctrl01              Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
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
nlk8s-ctrl01   1150m        28%      1037Mi          21%         
nlk8s-ctrl02   1206m        30%      2745Mi          33%         
nlk8s-ctrl03   511m         12%      2811Mi          35%         
nlk8s-node01    131m         1%       2314Mi          39%         
nlk8s-node02    457m         5%       4778Mi          61%         
nlk8s-node03    356m         4%       5673Mi          72%         
nlk8s-node04    565m         7%       5427Mi          69%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 313m         1073Mi          
kube-system              etcd-nlk8s-ctrl02                                           245m         119Mi           
kube-system              tetragon-mdsn9                                                    206m         556Mi           
kube-system              cilium-kghrg                                                      205m         285Mi           
logging                  promtail-lphvc                                                    194m         209Mi           
kube-system              cilium-22zgh                                                      169m         283Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 150m         1482Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                140m         1463Mi          
kube-system              tetragon-vbs6v                                                    97m          107Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                89m          1427Mi          
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
awx                      my-awx-task-756d768868-k9sdd                                      30m          1783Mi          
logging                  loki-0                                                            55m          1677Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 150m         1482Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                140m         1463Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                89m          1427Mi          
awx                      my-awx-web-7b5c595b4b-pg7v7                                       6m           1271Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 313m         1073Mi          
seaweedfs                seaweedfs-filer-0                                                 4m           1025Mi          
seaweedfs                seaweedfs-filer-1                                                 4m           770Mi           
monitoring               monitoring-grafana-9d45cc6d4-lbrsf                                11m          704Mi           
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
argocd            argocd-application-controller                     1               N/A               0                     167d
argocd            argocd-applicationset-controller                  1               N/A               0                     167d
argocd            argocd-redis                                      1               N/A               0                     167d
argocd            argocd-repo-server                                1               N/A               1                     167d
argocd            argocd-server                                     1               N/A               1                     167d
awx               awx-postgres-pdb                                  1               N/A               0                     167d
awx               awx-task-pdb                                      1               N/A               0                     167d
awx               awx-web-pdb                                       1               N/A               0                     167d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     167d
kube-system       coredns-pdb                                       1               N/A               1                     167d
kube-system       metrics-server-pdb                                1               N/A               0                     167d
monitoring        monitoring-grafana                                1               N/A               1                     32d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     32d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     32d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     167d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     53d
seaweedfs         seaweedfs-master                                  2               N/A               1                     53d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     53d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   189d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               158d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 166d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                164d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 166d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 166d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   169d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        168d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        165d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        59d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   148d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        153d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        152d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        157d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        168d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        152d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        153d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        170d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        154d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        154d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        169d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   147d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   170d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   190d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   167d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   167d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   167d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   167d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   167d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   167d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   167d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   167d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 14 |
| Certificates | 17 |
| ServiceMonitors | 26 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   62m          169d   
weekly-backup   Enabled   0 3 * * 0   4d           169d   
```

### Recent Backups (last 5)
```
daily-backup-20260510020053    4d1h
weekly-backup-20260510030053   4d
daily-backup-20260511020000    3d1h
daily-backup-20260512020002    2d1h
daily-backup-20260513020003    25h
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
monitoring          	monitoring            	6       	2026-05-05 23:56:04.059943929 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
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
argocd                   Active   169d
awx                      Active   190d
bentopdf                 Active   165d
cert-manager             Active   164d
cilium-secrets           Active   166d
cilium-spire             Active   166d
default                  Active   191d
echo-server              Active   59d
external-secrets         Active   165d
gatus                    Active   148d
gitlab-agent-k8s-agent   Active   170d
ingress-nginx            Active   189d
kube-node-lease          Active   191d
kube-public              Active   191d
kube-system              Active   191d
kubernetes-dashboard     Active   152d
logging                  Active   164d
monitoring               Active   190d
nfs-provisioner          Active   189d
opentofu-ns              Active   189d
pihole                   Active   170d
production               Active   170d
seaweedfs                Active   154d
synology-csi             Active   167d
velero                   Active   169d
well-known               Active   147d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           169d
argocd                   argocd-notifications-controller                   1/1     1            1           60d
argocd                   argocd-redis                                      1/1     1            1           169d
argocd                   argocd-repo-server                                2/2     2            2           169d
argocd                   argocd-server                                     2/2     2            2           169d
awx                      awx-operator-controller-manager                   1/1     1            1           190d
awx                      my-awx-task                                       1/1     1            1           190d
awx                      my-awx-web                                        1/1     1            1           190d
bentopdf                 bentopdf                                          1/1     1            1           165d
cert-manager             cert-manager                                      1/1     1            1           164d
cert-manager             cert-manager-cainjector                           1/1     1            1           164d
cert-manager             cert-manager-webhook                              1/1     1            1           164d
echo-server              echo-server                                       1/1     1            1           59d
external-secrets         external-secrets                                  1/1     1            1           165d
external-secrets         external-secrets-cert-controller                  1/1     1            1           165d
external-secrets         external-secrets-webhook                          1/1     1            1           165d
gatus                    gatus                                             1/1     1            1           148d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           170d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           189d
kube-system              cilium-operator                                   1/1     1            1           166d
kube-system              clustermesh-apiserver                             1/1     1            1           158d
kube-system              coredns                                           2/2     2            2           191d
kube-system              hubble-relay                                      1/1     1            1           166d
kube-system              hubble-ui                                         1/1     1            1           166d
kube-system              metrics-server                                    1/1     1            1           190d
kube-system              tetragon-operator                                 1/1     1            1           145d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           152d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           152d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           152d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           152d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           152d
monitoring               bgpalerter                                        1/1     1            1           150d
monitoring               monitoring-grafana                                2/2     2            2           32d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           32d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           32d
monitoring               snmp-exporter                                     1/1     1            1           152d
monitoring               thanos-query                                      2/2     2            2           153d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           189d
pihole                   pihole                                            1/1     1            1           165d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           153d
velero                   velero                                            1/1     1            1           169d
velero                   velero-ui                                         1/1     1            1           169d
well-known               well-known                                        1/1     1            1           147d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     169d
awx            my-awx-postgres-15                                     1/1     190d
cilium-spire   spire-server                                           1/1     166d
logging        loki                                                   1/1     145d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     32d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     32d
monitoring     thanos-compactor                                       1/1     153d
monitoring     thanos-store                                           2/2     153d
seaweedfs      seaweedfs-filer                                        2/2     154d
seaweedfs      seaweedfs-master                                       3/3     154d
seaweedfs      seaweedfs-volume                                       2/2     154d
synology-csi   synology-csi-controller                                1/1     167d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   166d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   166d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   166d
kube-system    tetragon                              7         7         7       7            7           <none>                   145d
logging        loki-canary                           4         4         4       4            4           <none>                   153d
logging        promtail                              7         7         7       7            7           <none>                   164d
monitoring     goldpinger                            7         7         7       7            7           <none>                   157d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   32d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   167d
velero         velero-node-agent                     4         4         4       4            4           <none>                   169d
```

---

*Full cluster context dump - v3.1.0*
