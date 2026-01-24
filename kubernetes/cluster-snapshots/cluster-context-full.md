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

**Generated:** 2026-01-24 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 747 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.34.2 |
| CNI | Cilium 1.18.4 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 143 |

### Node Details (with Taints & Labels)

#### nlk8s-ctrl01
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 3795Mi
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-ctrl02
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 3996Mi
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-ctrl03
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 3886092Ki
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node01
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006756Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node02
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006748Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node03
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006740Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node04
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006752Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
_None - all pods are Running or Completed_

### High Restart Pods (>3 restarts)
- awx/awx-operator-controller-manager-846b99bbd-t9589: 8 restarts
- cert-manager/cert-manager-75944f484-4v6qh: 9 restarts
- cert-manager/cert-manager-cainjector-56b4cf957-s7xd9: 7 restarts
- cilium-spire/spire-agent-xwbn2: 8 restarts
- kube-system/cilium-22zgh: 8 restarts
- kube-system/cilium-envoy-mmfnj: 8 restarts
- kube-system/cilium-operator-6b94496fcd-l6cjl: 73 restarts
- kube-system/etcd-nlk8s-ctrl01: 14 restarts
- kube-system/etcd-nlk8s-ctrl02: 38 restarts
- kube-system/etcd-nlk8s-ctrl03: 4 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 101 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 55 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 12 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 83 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 21 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 69 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 20 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 21 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 18 restarts
- kube-system/tetragon-mdsn9: 16 restarts
- logging/loki-0: 12 restarts
- logging/promtail-rxt6j: 8 restarts
- monitoring/bgpalerter-596d7b756b-pxcb5: 8 restarts
- monitoring/goldpinger-4fvxd: 9 restarts
- monitoring/goldpinger-qs5xt: 4 restarts
- monitoring/monitoring-grafana-9ccf6f977-mhjwg: 39 restarts
- monitoring/monitoring-grafana-9ccf6f977-w47db: 30 restarts
- monitoring/monitoring-kube-state-metrics-74d579585b-6cprn: 10 restarts
- monitoring/monitoring-prometheus-node-exporter-d5wkz: 8 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b4956swwjx: 13 restarts
- seaweedfs/seaweedfs-filer-0: 30 restarts
- seaweedfs/seaweedfs-filer-1: 25 restarts
- synology-csi/synology-csi-node-zch7n: 16 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON      OBJECT                                  MESSAGE
kube-system   16m         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system   93s         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Readiness probe failed: HTTP probe failed with statuscode: 500
```

---

## Workload Map

### Namespace: `argocd`

1/- **Deployment: argocd-applicationset-controller** (1) → Svc:argocd-applicationset-controller (ClusterIP) → Ingress:argocd.example.net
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
nlk8s-ctrl01   1478m        36%      1978Mi          52%         
nlk8s-ctrl02   1100m        27%      2143Mi          53%         
nlk8s-ctrl03   320m         8%       2380Mi          62%         
nlk8s-node01    434m         5%       3541Mi          45%         
nlk8s-node02    465m         5%       5208Mi          66%         
nlk8s-node03    440m         5%       4150Mi          53%         
nlk8s-node04    619m         7%       5449Mi          69%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 278m         969Mi           
kube-system              hubble-ui-576dcd986f-wthq8                                        202m         878Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                195m         1301Mi          
kube-system              etcd-nlk8s-ctrl02                                           189m         106Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                185m         1208Mi          
kube-system              cilium-22zgh                                                      162m         270Mi           
kube-system              tetragon-mdsn9                                                    156m         168Mi           
kube-system              cilium-mvsq5                                                      132m         175Mi           
kube-system              tetragon-vbs6v                                                    122m         132Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 117m         1358Mi          
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
logging                  loki-0                                                            51m          1788Mi          
awx                      my-awx-task-6f8f46478-wkz6j                                       32m          1582Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 117m         1358Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                195m         1301Mi          
awx                      my-awx-web-7bc5ccfbf4-bkrlp                                       11m          1266Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                185m         1208Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 278m         969Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                                 81m          895Mi           
kube-system              hubble-ui-576dcd986f-wthq8                                        202m         878Mi           
monitoring               monitoring-grafana-9ccf6f977-w47db                                11m          726Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
monitoring: CPU=2120m Mem=7600Mi
kube-system: CPU=2060m Mem=472Mi
awx: CPU=1855m Mem=3552Mi
seaweedfs: CPU=1200m Mem=2944Mi
ingress-nginx: CPU=1000m Mem=1024Mi
logging: CPU=850m Mem=2496Mi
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
argocd            argocd-application-controller                     1               N/A               0                     57d
argocd            argocd-applicationset-controller                  1               N/A               0                     57d
argocd            argocd-redis                                      1               N/A               0                     57d
argocd            argocd-repo-server                                1               N/A               1                     57d
argocd            argocd-server                                     1               N/A               1                     57d
awx               awx-postgres-pdb                                  1               N/A               0                     57d
awx               awx-task-pdb                                      1               N/A               0                     57d
awx               awx-web-pdb                                       1               N/A               0                     57d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     57d
kube-system       coredns-pdb                                       1               N/A               1                     57d
kube-system       metrics-server-pdb                                1               N/A               0                     57d
monitoring        monitoring-grafana                                1               N/A               1                     57d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     57d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     57d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     57d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   79d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               48d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 56d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                54d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 56d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 56d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   59d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        58d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        55d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   38d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        43d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        42d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        47d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        58d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        42d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        43d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        60d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        44d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        44d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        59d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   37d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   60d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   80d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   57d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   57d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   57d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   57d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   57d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   57d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   57d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   57d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 3 |
| External Secrets | 14 |
| Certificates | 5 |
| ServiceMonitors | 31 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE   PAUSED
daily-backup    Enabled   0 2 * * *   61m          59d   
weekly-backup   Enabled   0 3 * * 0   6d           59d   
```

### Recent Backups (last 5)
```
daily-backup-20260119020015    5d1h
daily-backup-20260120020016    4d1h
daily-backup-20260121020017    3d1h
daily-backup-20260122020018    2d1h
daily-backup-20260123020019    25h
```

---

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	3       	2025-11-29 02:18:52.98547378 +0000 UTC 	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	20      	2025-12-12 16:06:57.516153767 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets    	external-secrets      	2       	2025-12-16 13:20:23.175188029 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	8       	2025-12-17 17:38:33.246089847 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent           	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
kubernetes-dashboard	kubernetes-dashboard  	1       	2025-12-12 11:22:00.351838712 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	10      	2025-12-20 00:53:40.31805239 +0000 UTC 	deployed	loki-6.46.0                           	3.5.7      
monitoring          	monitoring            	25      	2025-12-26 23:00:11.225695324 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	7       	2025-12-20 00:06:56.11230417 +0000 UTC 	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	1       	2025-12-11 00:12:58.814719121 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   59d
awx                      Active   80d
bentopdf                 Active   55d
cert-manager             Active   54d
cilium-secrets           Active   56d
cilium-spire             Active   56d
default                  Active   81d
external-secrets         Active   55d
gatus                    Active   38d
gitlab-agent-k8s-agent   Active   60d
ingress-nginx            Active   79d
kube-node-lease          Active   81d
kube-public              Active   81d
kube-system              Active   81d
kubernetes-dashboard     Active   42d
logging                  Active   54d
monitoring               Active   80d
nfs-provisioner          Active   79d
opentofu-ns              Active   79d
pihole                   Active   60d
production               Active   60d
seaweedfs                Active   44d
synology-csi             Active   57d
velero                   Active   59d
well-known               Active   37d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           59d
argocd                   argocd-redis                                      1/1     1            1           59d
argocd                   argocd-repo-server                                2/2     2            2           59d
argocd                   argocd-server                                     2/2     2            2           59d
awx                      awx-operator-controller-manager                   1/1     1            1           80d
awx                      my-awx-task                                       1/1     1            1           80d
awx                      my-awx-web                                        1/1     1            1           80d
bentopdf                 bentopdf                                          1/1     1            1           55d
cert-manager             cert-manager                                      1/1     1            1           54d
cert-manager             cert-manager-cainjector                           1/1     1            1           54d
cert-manager             cert-manager-webhook                              1/1     1            1           54d
external-secrets         external-secrets                                  1/1     1            1           55d
external-secrets         external-secrets-cert-controller                  1/1     1            1           55d
external-secrets         external-secrets-webhook                          1/1     1            1           55d
gatus                    gatus                                             1/1     1            1           38d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           60d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           79d
kube-system              cilium-operator                                   1/1     1            1           56d
kube-system              clustermesh-apiserver                             1/1     1            1           48d
kube-system              coredns                                           2/2     2            2           81d
kube-system              hubble-relay                                      1/1     1            1           56d
kube-system              hubble-ui                                         1/1     1            1           56d
kube-system              metrics-server                                    1/1     1            1           80d
kube-system              tetragon-operator                                 1/1     1            1           35d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           42d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           42d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           42d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           42d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           42d
monitoring               bgpalerter                                        1/1     1            1           40d
monitoring               monitoring-grafana                                2/2     2            2           57d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           79d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           79d
monitoring               snmp-exporter                                     1/1     1            1           42d
monitoring               thanos-query                                      2/2     2            2           43d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           79d
pihole                   pihole                                            1/1     1            1           55d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           43d
velero                   velero                                            1/1     1            1           59d
velero                   velero-ui                                         1/1     1            1           59d
well-known               well-known                                        1/1     1            1           37d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     59d
awx            my-awx-postgres-15                                     1/1     80d
cilium-spire   spire-server                                           1/1     56d
logging        loki                                                   1/1     35d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     57d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     57d
monitoring     thanos-compactor                                       1/1     43d
monitoring     thanos-store                                           2/2     43d
seaweedfs      seaweedfs-filer                                        2/2     44d
seaweedfs      seaweedfs-master                                       3/3     44d
seaweedfs      seaweedfs-volume                                       2/2     44d
synology-csi   synology-csi-controller                                1/1     57d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   56d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   56d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   56d
kube-system    tetragon                              7         7         7       7            7           <none>                   35d
logging        loki-canary                           4         4         4       4            4           <none>                   43d
logging        promtail                              7         7         7       7            7           <none>                   54d
monitoring     goldpinger                            7         7         7       7            7           <none>                   47d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   79d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   57d
velero         velero-node-agent                     4         4         4       4            4           <none>                   59d
```

---

*Full cluster context dump - v3.1.0*
