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

**Generated:** 2026-03-16 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 1249 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.34.2 |
| CNI | Cilium 1.18.4 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 145 |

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
- **CPU:** 4 | **Memory:** 3996Mi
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
- awx/awx-operator-controller-manager-846b99bbd-t9589: 16 restarts
- awx/my-awx-web-7bc5ccfbf4-bkrlp: 92 restarts
- cert-manager/cert-manager-75944f484-4v6qh: 12 restarts
- cert-manager/cert-manager-cainjector-56b4cf957-s7xd9: 11 restarts
- cilium-spire/spire-agent-xwbn2: 8 restarts
- kube-system/cilium-22zgh: 8 restarts
- kube-system/cilium-envoy-mmfnj: 8 restarts
- kube-system/cilium-operator-6b94496fcd-l6cjl: 94 restarts
- kube-system/etcd-nlk8s-ctrl01: 65 restarts
- kube-system/etcd-nlk8s-ctrl02: 38 restarts
- kube-system/etcd-nlk8s-ctrl03: 6 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 386 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 56 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 86 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 24 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 77 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 24 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 24 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 22 restarts
- kube-system/tetragon-878gv: 4 restarts
- kube-system/tetragon-mdsn9: 16 restarts
- logging/loki-0: 46 restarts
- monitoring/goldpinger-4fvxd: 9 restarts
- monitoring/goldpinger-cjzc4: 5 restarts
- monitoring/goldpinger-qs5xt: 5 restarts
- monitoring/monitoring-grafana-68dbd786f9-9m48b: 9 restarts
- monitoring/monitoring-grafana-68dbd786f9-zs6md: 7 restarts
- monitoring/monitoring-kube-state-metrics-74d579585b-6cprn: 16 restarts
- monitoring/monitoring-prometheus-node-exporter-d5wkz: 8 restarts
- monitoring/thanos-compactor-0: 6 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b4956swwjx: 24 restarts
- seaweedfs/seaweedfs-master-2: 111 restarts
- synology-csi/synology-csi-node-l72f8: 4 restarts
- synology-csi/synology-csi-node-zch7n: 16 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON      OBJECT                                  MESSAGE
kube-system   31m         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system   5m59s       Warning   Unhealthy   pod/etcd-nlk8s-ctrl01             Liveness probe failed: Get "http://127.0.0.1:2381/livez": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system   5m13s       Warning   Unhealthy   pod/etcd-nlk8s-ctrl01             Readiness probe failed: HTTP probe failed with statuscode: 503
kube-system   4m58s       Warning   Unhealthy   pod/etcd-nlk8s-ctrl01             Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system   3s          Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Readiness probe failed: HTTP probe failed with statuscode: 500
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
nlk8s-ctrl01   1361m        34%      2968Mi          37%         
nlk8s-ctrl02   1856m        46%      2722Mi          68%         
nlk8s-ctrl03   356m         8%       3277Mi          41%         
nlk8s-node01    555m         6%       4947Mi          63%         
nlk8s-node02    557m         6%       5294Mi          67%         
nlk8s-node03    317m         3%       3874Mi          49%         
nlk8s-node04    332m         4%       3318Mi          42%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 488m         1150Mi          
kube-system              etcd-nlk8s-ctrl02                                           303m         215Mi           
monitoring               bgpalerter-596d7b756b-256bk                                       236m         662Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                223m         1378Mi          
kube-system              tetragon-mdsn9                                                    212m         188Mi           
kube-system              cilium-22zgh                                                      190m         282Mi           
kube-system              cilium-kghrg                                                      154m         188Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 140m         1379Mi          
logging                  promtail-m2gzm                                                    124m         59Mi            
kube-system              cilium-2jfkz                                                      113m         277Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
logging                  loki-0                                                            112m         2136Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                84m          1396Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 140m         1379Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                223m         1378Mi          
awx                      my-awx-task-6f8f46478-wkz6j                                       23m          1237Mi          
awx                      my-awx-web-7bc5ccfbf4-bkrlp                                       13m          1226Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 488m         1150Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 101m         730Mi           
monitoring               monitoring-grafana-68dbd786f9-zs6md                               12m          716Mi           
monitoring               monitoring-grafana-68dbd786f9-9m48b                               15m          709Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
monitoring: CPU=2120m Mem=7600Mi
kube-system: CPU=2060m Mem=472Mi
awx: CPU=1855m Mem=3552Mi
seaweedfs: CPU=1200m Mem=2944Mi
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
argocd            argocd-application-controller                     1               N/A               0                     108d
argocd            argocd-applicationset-controller                  1               N/A               0                     108d
argocd            argocd-redis                                      1               N/A               0                     108d
argocd            argocd-repo-server                                1               N/A               1                     108d
argocd            argocd-server                                     1               N/A               1                     108d
awx               awx-postgres-pdb                                  1               N/A               0                     108d
awx               awx-task-pdb                                      1               N/A               0                     108d
awx               awx-web-pdb                                       1               N/A               0                     108d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     108d
kube-system       coredns-pdb                                       1               N/A               1                     108d
kube-system       metrics-server-pdb                                1               N/A               0                     108d
monitoring        monitoring-grafana                                1               N/A               1                     108d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     108d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     108d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     108d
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
| ClusterIP | 69 |
| NodePort | 6 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   130d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               99d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 107d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                105d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 107d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 107d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   110d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        109d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        106d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        9h
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   89d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        94d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        93d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        98d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        109d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        93d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        94d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        111d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        95d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        95d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        110d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   88d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   111d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   131d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   108d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   108d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   108d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   108d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   108d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   108d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   108d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   108d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 14 |
| Certificates | 6 |
| ServiceMonitors | 27 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   61m          110d   
weekly-backup   Enabled   0 3 * * 0   24h          110d   
```

### Recent Backups (last 5)
```
daily-backup-20260218020050    11h
daily-backup-20260311020015    11h
daily-backup-20260216020047    11h
daily-backup-20260227020000    11h
daily-backup-20260304020007    11h
```

---

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	9       	2026-03-15 17:16:45.748376325 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	20      	2025-12-12 16:06:57.516153767 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets    	external-secrets      	2       	2025-12-16 13:20:23.175188029 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	9       	2026-03-11 00:24:34.420335322 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent           	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	10      	2025-12-20 00:53:40.31805239 +0000 UTC 	deployed	loki-6.46.0                           	3.5.7      
monitoring          	monitoring            	29      	2026-03-14 22:15:19.108793576 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	2       	2026-03-15 16:41:49.34460722 +0000 UTC 	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   110d
awx                      Active   131d
bentopdf                 Active   106d
cert-manager             Active   105d
cilium-secrets           Active   107d
cilium-spire             Active   107d
default                  Active   132d
echo-server              Active   9h
external-secrets         Active   106d
gatus                    Active   89d
gitlab-agent-k8s-agent   Active   111d
ingress-nginx            Active   130d
kube-node-lease          Active   132d
kube-public              Active   132d
kube-system              Active   132d
kubernetes-dashboard     Active   93d
logging                  Active   105d
monitoring               Active   131d
nfs-provisioner          Active   130d
opentofu-ns              Active   130d
pihole                   Active   111d
production               Active   111d
seaweedfs                Active   95d
synology-csi             Active   108d
velero                   Active   110d
well-known               Active   88d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           110d
argocd                   argocd-notifications-controller                   1/1     1            1           32h
argocd                   argocd-redis                                      1/1     1            1           110d
argocd                   argocd-repo-server                                2/2     2            2           110d
argocd                   argocd-server                                     2/2     2            2           110d
awx                      awx-operator-controller-manager                   1/1     1            1           131d
awx                      my-awx-task                                       1/1     1            1           131d
awx                      my-awx-web                                        1/1     1            1           131d
bentopdf                 bentopdf                                          1/1     1            1           106d
cert-manager             cert-manager                                      1/1     1            1           105d
cert-manager             cert-manager-cainjector                           1/1     1            1           105d
cert-manager             cert-manager-webhook                              1/1     1            1           105d
echo-server              echo-server                                       1/1     1            1           9h
external-secrets         external-secrets                                  1/1     1            1           106d
external-secrets         external-secrets-cert-controller                  1/1     1            1           106d
external-secrets         external-secrets-webhook                          1/1     1            1           106d
gatus                    gatus                                             1/1     1            1           89d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           111d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           130d
kube-system              cilium-operator                                   1/1     1            1           107d
kube-system              clustermesh-apiserver                             1/1     1            1           99d
kube-system              coredns                                           2/2     2            2           132d
kube-system              hubble-relay                                      1/1     1            1           107d
kube-system              hubble-ui                                         1/1     1            1           107d
kube-system              metrics-server                                    1/1     1            1           131d
kube-system              tetragon-operator                                 1/1     1            1           86d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           93d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           93d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           93d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           93d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           93d
monitoring               bgpalerter                                        1/1     1            1           91d
monitoring               monitoring-grafana                                2/2     2            2           108d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           130d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           130d
monitoring               snmp-exporter                                     1/1     1            1           93d
monitoring               thanos-query                                      2/2     2            2           94d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           130d
pihole                   pihole                                            1/1     1            1           106d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           94d
velero                   velero                                            1/1     1            1           110d
velero                   velero-ui                                         1/1     1            1           110d
well-known               well-known                                        1/1     1            1           88d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     110d
awx            my-awx-postgres-15                                     1/1     131d
cilium-spire   spire-server                                           1/1     107d
logging        loki                                                   1/1     86d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     108d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     108d
monitoring     thanos-compactor                                       1/1     94d
monitoring     thanos-store                                           2/2     94d
seaweedfs      seaweedfs-filer                                        2/2     95d
seaweedfs      seaweedfs-master                                       3/3     95d
seaweedfs      seaweedfs-volume                                       2/2     95d
synology-csi   synology-csi-controller                                1/1     108d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   107d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   107d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   107d
kube-system    tetragon                              7         7         7       7            7           <none>                   86d
logging        loki-canary                           4         4         4       4            4           <none>                   94d
logging        promtail                              7         7         7       7            7           <none>                   105d
monitoring     goldpinger                            7         7         7       7            7           <none>                   98d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   130d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   108d
velero         velero-node-agent                     4         4         4       4            4           <none>                   110d
```

---

*Full cluster context dump - v3.1.0*
