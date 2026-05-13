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

**Generated:** 2026-05-13 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 2104 | ⚠️ |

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
- kube-system/kube-apiserver-nlk8s-ctrl01: 1368 restarts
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
- monitoring/bgpalerter-596d7b756b-kngvb: 4 restarts
- monitoring/goldpinger-4fvxd: 10 restarts
- monitoring/goldpinger-b44g9: 6 restarts
- monitoring/goldpinger-cjzc4: 5 restarts
- monitoring/goldpinger-f72lw: 7 restarts
- monitoring/goldpinger-qs5xt: 5 restarts
- monitoring/goldpinger-vtfpx: 9 restarts
- monitoring/monitoring-grafana-9d45cc6d4-l558l: 32 restarts
- monitoring/monitoring-grafana-9d45cc6d4-lbrsf: 127 restarts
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
NAMESPACE     LAST SEEN   TYPE      REASON          OBJECT                                   MESSAGE
kube-system   108m        Warning   Unhealthy       pod/kube-apiserver-nlk8s-ctrl01    Startup probe failed: HTTP probe failed with statuscode: 500
monitoring    106m        Warning   BackOff         pod/monitoring-grafana-9d45cc6d4-l558l   Back-off restarting failed container grafana-sc-dashboard in pod monitoring-grafana-9d45cc6d4-l558l_monitoring(fad699e0-3b5e-4ada-a6ca-b704a61c9756)
kube-system   93m         Warning   BackOff         pod/kube-apiserver-nlk8s-ctrl01    Back-off restarting failed container kube-apiserver in pod kube-apiserver-nlk8s-ctrl01_kube-system(e6c71440b6c04026167886206323b860)
awx           53m         Warning   FailedKillPod   pod/automation-job-21283-vb6dk           error killing pod: failed to "KillContainer" for "worker" with KillContainerError: "rpc error: code = Unknown desc = failed to stop container \"7bd74cf8c3aca94ad60b52499a5786dfd68a2081564d91a4b4e9c29351d2c2a6\": ttrpc: closed"
kube-system   51m         Warning   Unhealthy       pod/kube-apiserver-nlk8s-ctrl01    Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system   43m         Warning   Unhealthy       pod/kube-apiserver-nlk8s-ctrl02    Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system   37m         Warning   Unhealthy       pod/kube-apiserver-nlk8s-ctrl03    Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system   37m         Warning   Unhealthy       pod/etcd-nlk8s-ctrl01              Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system   26m         Warning   Unhealthy       pod/etcd-nlk8s-ctrl01              Readiness probe failed: HTTP probe failed with statuscode: 503
kube-system   12s         Warning   Unhealthy       pod/kube-apiserver-nlk8s-ctrl01    Readiness probe failed: HTTP probe failed with statuscode: 500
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
nlk8s-ctrl01   1177m        29%      1963Mi          40%         
nlk8s-ctrl02   1275m        31%      3010Mi          37%         
nlk8s-ctrl03   417m         10%      2622Mi          33%         
nlk8s-node01    248m         3%       1890Mi          32%         
nlk8s-node02    1078m        13%      4773Mi          61%         
nlk8s-node03    1046m        13%      6146Mi          78%         
nlk8s-node04    580m         7%       5128Mi          65%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 301m         1296Mi          
ingress-nginx            ingress-nginx-controller-54679f6994-jkxnn                         299m         154Mi           
kube-system              tetragon-mdsn9                                                    256m         553Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 251m         1342Mi          
kube-system              etcd-nlk8s-ctrl02                                           239m         115Mi           
kube-system              cilium-kghrg                                                      203m         273Mi           
kube-system              cilium-22zgh                                                      184m         281Mi           
seaweedfs                seaweedfs-filer-0                                                 184m         785Mi           
seaweedfs                seaweedfs-filer-1                                                 157m         1008Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                155m         1352Mi          
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
awx                      my-awx-task-756d768868-k9sdd                                      18m          1645Mi          
logging                  loki-0                                                            121m         1513Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                93m          1454Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                155m         1352Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 251m         1342Mi          
awx                      my-awx-web-7b5c595b4b-pg7v7                                       13m          1298Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 301m         1296Mi          
seaweedfs                seaweedfs-filer-1                                                 157m         1008Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 47m          859Mi           
seaweedfs                seaweedfs-filer-0                                                 184m         785Mi           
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
argocd            argocd-application-controller                     1               N/A               0                     166d
argocd            argocd-applicationset-controller                  1               N/A               0                     166d
argocd            argocd-redis                                      1               N/A               0                     166d
argocd            argocd-repo-server                                1               N/A               1                     166d
argocd            argocd-server                                     1               N/A               1                     166d
awx               awx-postgres-pdb                                  1               N/A               0                     166d
awx               awx-task-pdb                                      1               N/A               0                     166d
awx               awx-web-pdb                                       1               N/A               0                     166d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     166d
kube-system       coredns-pdb                                       1               N/A               1                     166d
kube-system       metrics-server-pdb                                1               N/A               0                     166d
monitoring        monitoring-grafana                                1               N/A               1                     31d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     31d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     31d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     166d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     52d
seaweedfs         seaweedfs-master                                  2               N/A               1                     52d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     52d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   188d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               157d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 165d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                163d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 165d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 165d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   168d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        167d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        164d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        58d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   147d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        152d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        151d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        156d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        167d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        151d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        152d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        169d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        153d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        153d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        168d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   146d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   169d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   189d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   166d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   166d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   166d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   166d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   166d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   166d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   166d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   166d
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
daily-backup    Enabled   0 2 * * *   61m          168d   
weekly-backup   Enabled   0 3 * * 0   3d           168d   
```

### Recent Backups (last 5)
```
daily-backup-20260509020052    4d1h
daily-backup-20260510020053    3d1h
weekly-backup-20260510030053   3d
daily-backup-20260511020000    2d1h
daily-backup-20260512020002    25h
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
argocd                   Active   168d
awx                      Active   189d
bentopdf                 Active   164d
cert-manager             Active   163d
cilium-secrets           Active   165d
cilium-spire             Active   165d
default                  Active   190d
echo-server              Active   58d
external-secrets         Active   164d
gatus                    Active   147d
gitlab-agent-k8s-agent   Active   169d
ingress-nginx            Active   188d
kube-node-lease          Active   190d
kube-public              Active   190d
kube-system              Active   190d
kubernetes-dashboard     Active   151d
logging                  Active   163d
monitoring               Active   189d
nfs-provisioner          Active   188d
opentofu-ns              Active   188d
pihole                   Active   169d
production               Active   169d
seaweedfs                Active   153d
synology-csi             Active   166d
velero                   Active   168d
well-known               Active   146d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           168d
argocd                   argocd-notifications-controller                   1/1     1            1           59d
argocd                   argocd-redis                                      1/1     1            1           168d
argocd                   argocd-repo-server                                2/2     2            2           168d
argocd                   argocd-server                                     2/2     2            2           168d
awx                      awx-operator-controller-manager                   1/1     1            1           189d
awx                      my-awx-task                                       1/1     1            1           189d
awx                      my-awx-web                                        1/1     1            1           189d
bentopdf                 bentopdf                                          1/1     1            1           164d
cert-manager             cert-manager                                      1/1     1            1           163d
cert-manager             cert-manager-cainjector                           1/1     1            1           163d
cert-manager             cert-manager-webhook                              1/1     1            1           163d
echo-server              echo-server                                       1/1     1            1           58d
external-secrets         external-secrets                                  1/1     1            1           164d
external-secrets         external-secrets-cert-controller                  1/1     1            1           164d
external-secrets         external-secrets-webhook                          1/1     1            1           164d
gatus                    gatus                                             1/1     1            1           147d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           169d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           188d
kube-system              cilium-operator                                   1/1     1            1           165d
kube-system              clustermesh-apiserver                             1/1     1            1           157d
kube-system              coredns                                           2/2     2            2           190d
kube-system              hubble-relay                                      1/1     1            1           165d
kube-system              hubble-ui                                         1/1     1            1           165d
kube-system              metrics-server                                    1/1     1            1           189d
kube-system              tetragon-operator                                 1/1     1            1           144d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           151d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           151d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           151d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           151d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           151d
monitoring               bgpalerter                                        1/1     1            1           149d
monitoring               monitoring-grafana                                2/2     2            2           31d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           31d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           31d
monitoring               snmp-exporter                                     1/1     1            1           151d
monitoring               thanos-query                                      2/2     2            2           152d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           188d
pihole                   pihole                                            1/1     1            1           164d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           152d
velero                   velero                                            1/1     1            1           168d
velero                   velero-ui                                         1/1     1            1           168d
well-known               well-known                                        1/1     1            1           146d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     168d
awx            my-awx-postgres-15                                     1/1     189d
cilium-spire   spire-server                                           1/1     165d
logging        loki                                                   1/1     144d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     31d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     31d
monitoring     thanos-compactor                                       1/1     152d
monitoring     thanos-store                                           2/2     152d
seaweedfs      seaweedfs-filer                                        2/2     153d
seaweedfs      seaweedfs-master                                       3/3     153d
seaweedfs      seaweedfs-volume                                       2/2     153d
synology-csi   synology-csi-controller                                1/1     166d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   165d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   165d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   165d
kube-system    tetragon                              7         7         7       7            7           <none>                   144d
logging        loki-canary                           4         4         4       4            4           <none>                   152d
logging        promtail                              7         7         7       7            7           <none>                   163d
monitoring     goldpinger                            7         7         7       7            7           <none>                   156d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   31d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   166d
velero         velero-node-agent                     4         4         4       4            4           <none>                   168d
```

---

*Full cluster context dump - v3.1.0*
