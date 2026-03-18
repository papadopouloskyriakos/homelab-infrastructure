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

**Generated:** 2026-03-18 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 1267 | ⚠️ |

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
- awx/awx-operator-controller-manager-846b99bbd-t9589: 17 restarts
- awx/my-awx-web-7bc5ccfbf4-bkrlp: 92 restarts
- cert-manager/cert-manager-75944f484-4v6qh: 12 restarts
- cert-manager/cert-manager-cainjector-56b4cf957-s7xd9: 11 restarts
- cilium-spire/spire-agent-xwbn2: 8 restarts
- kube-system/cilium-22zgh: 8 restarts
- kube-system/cilium-envoy-mmfnj: 8 restarts
- kube-system/cilium-operator-6b94496fcd-l6cjl: 95 restarts
- kube-system/etcd-nlk8s-ctrl01: 68 restarts
- kube-system/etcd-nlk8s-ctrl02: 38 restarts
- kube-system/etcd-nlk8s-ctrl03: 6 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 395 restarts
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
- logging/loki-0: 47 restarts
- monitoring/goldpinger-4fvxd: 9 restarts
- monitoring/goldpinger-cjzc4: 5 restarts
- monitoring/goldpinger-qs5xt: 5 restarts
- monitoring/monitoring-grafana-68dbd786f9-9m48b: 10 restarts
- monitoring/monitoring-grafana-68dbd786f9-zs6md: 10 restarts
- monitoring/monitoring-kube-state-metrics-74d579585b-6cprn: 16 restarts
- monitoring/monitoring-prometheus-node-exporter-d5wkz: 8 restarts
- monitoring/thanos-compactor-0: 6 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b4956swwjx: 26 restarts
- seaweedfs/seaweedfs-master-2: 111 restarts
- synology-csi/synology-csi-node-l72f8: 4 restarts
- synology-csi/synology-csi-node-zch7n: 16 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON                  OBJECT                                          MESSAGE
monitoring    36m         Warning   Unhealthy               pod/monitoring-prometheus-node-exporter-d5wkz   Liveness probe failed: Get "http://10.0.X.X:9100/": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system   29m         Warning   Unhealthy               pod/kube-apiserver-nlk8s-ctrl01           Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system   21m         Warning   Unhealthy               pod/etcd-nlk8s-ctrl01                     Readiness probe failed: HTTP probe failed with statuscode: 503
kube-system   18m         Warning   Unhealthy               pod/etcd-nlk8s-ctrl01                     Readiness probe failed: Get "http://127.0.0.1:2381/readyz": dial tcp 127.0.0.1:2381: connect: connection refused
kube-system   15m         Warning   Unhealthy               pod/kube-apiserver-nlk8s-ctrl01           Readiness probe failed: Get "https://10.0.X.X:6443/readyz": dial tcp 10.0.X.X:6443: connect: connection refused
default       14m         Warning   InvalidProviderConfig   clustersecretstore/openbao                      unable to log in to auth method: unable to log in with Kubernetes auth: context deadline exceeded
kube-system   2m3s        Warning   Unhealthy               pod/kube-apiserver-nlk8s-ctrl01           Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system   106s        Warning   Unhealthy               pod/etcd-nlk8s-ctrl01                     Liveness probe failed: Get "http://127.0.0.1:2381/livez": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system   106s        Warning   Unhealthy               pod/etcd-nlk8s-ctrl01                     Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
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
nlk8s-ctrl01   1242m        31%      2901Mi          37%         
nlk8s-ctrl02   1747m        43%      2775Mi          69%         
nlk8s-ctrl03   275m         6%       3216Mi          41%         
nlk8s-node01    662m         8%       4820Mi          61%         
nlk8s-node02    526m         6%       5266Mi          67%         
nlk8s-node03    265m         3%       3691Mi          47%         
nlk8s-node04    293m         3%       3684Mi          47%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 354m         1254Mi          
kube-system              tetragon-mdsn9                                                    296m         185Mi           
kube-system              etcd-nlk8s-ctrl02                                           289m         180Mi           
kube-system              cilium-22zgh                                                      245m         276Mi           
logging                  loki-0                                                            203m         2050Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                190m         1271Mi          
kube-system              cilium-kghrg                                                      164m         208Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                146m         1289Mi          
kube-system              cilium-mvsq5                                                      118m         221Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 111m         1382Mi          
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
logging                  loki-0                                                            203m         2050Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 111m         1382Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                146m         1289Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                190m         1271Mi          
awx                      my-awx-web-7bc5ccfbf4-bkrlp                                       13m          1261Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 354m         1254Mi          
awx                      my-awx-task-6f8f46478-wkz6j                                       36m          1184Mi          
monitoring               monitoring-grafana-68dbd786f9-zs6md                               14m          741Mi           
monitoring               monitoring-grafana-68dbd786f9-9m48b                               12m          714Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                                 81m          634Mi           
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
argocd            argocd-application-controller                     1               N/A               0                     110d
argocd            argocd-applicationset-controller                  1               N/A               0                     110d
argocd            argocd-redis                                      1               N/A               0                     110d
argocd            argocd-repo-server                                1               N/A               1                     110d
argocd            argocd-server                                     1               N/A               1                     110d
awx               awx-postgres-pdb                                  1               N/A               0                     110d
awx               awx-task-pdb                                      1               N/A               0                     110d
awx               awx-web-pdb                                       1               N/A               0                     110d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     110d
kube-system       coredns-pdb                                       1               N/A               1                     110d
kube-system       metrics-server-pdb                                1               N/A               0                     110d
monitoring        monitoring-grafana                                1               N/A               1                     110d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     110d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     110d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     110d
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   132d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               101d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 109d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                107d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 109d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 109d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   112d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        111d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        108d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        2d9h
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   91d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        96d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        95d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        100d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        111d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        95d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        96d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        113d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        97d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        97d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        112d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   90d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   113d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   133d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   110d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   110d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   110d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   110d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   110d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   110d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   110d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   110d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 14 |
| Certificates | 12 |
| ServiceMonitors | 27 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   62m          112d   
weekly-backup   Enabled   0 3 * * 0   3d           112d   
```

### Recent Backups (last 5)
```
daily-backup-20260311020015    2d11h
daily-backup-20260304020007    2d11h
daily-backup-20260224020057    2d11h
daily-backup-20260316020039    2d1h
daily-backup-20260317020040    25h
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
argocd                   Active   112d
awx                      Active   133d
bentopdf                 Active   108d
cert-manager             Active   107d
cilium-secrets           Active   109d
cilium-spire             Active   109d
default                  Active   134d
echo-server              Active   2d9h
external-secrets         Active   108d
gatus                    Active   91d
gitlab-agent-k8s-agent   Active   113d
ingress-nginx            Active   132d
kube-node-lease          Active   134d
kube-public              Active   134d
kube-system              Active   134d
kubernetes-dashboard     Active   95d
logging                  Active   107d
monitoring               Active   133d
nfs-provisioner          Active   132d
opentofu-ns              Active   132d
pihole                   Active   113d
production               Active   113d
seaweedfs                Active   97d
synology-csi             Active   110d
velero                   Active   112d
well-known               Active   90d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           112d
argocd                   argocd-notifications-controller                   1/1     1            1           3d8h
argocd                   argocd-redis                                      1/1     1            1           112d
argocd                   argocd-repo-server                                2/2     2            2           112d
argocd                   argocd-server                                     2/2     2            2           112d
awx                      awx-operator-controller-manager                   1/1     1            1           133d
awx                      my-awx-task                                       1/1     1            1           133d
awx                      my-awx-web                                        1/1     1            1           133d
bentopdf                 bentopdf                                          1/1     1            1           108d
cert-manager             cert-manager                                      1/1     1            1           107d
cert-manager             cert-manager-cainjector                           1/1     1            1           107d
cert-manager             cert-manager-webhook                              1/1     1            1           107d
echo-server              echo-server                                       1/1     1            1           2d9h
external-secrets         external-secrets                                  1/1     1            1           108d
external-secrets         external-secrets-cert-controller                  1/1     1            1           108d
external-secrets         external-secrets-webhook                          1/1     1            1           108d
gatus                    gatus                                             1/1     1            1           91d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           113d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           132d
kube-system              cilium-operator                                   1/1     1            1           109d
kube-system              clustermesh-apiserver                             1/1     1            1           101d
kube-system              coredns                                           2/2     2            2           134d
kube-system              hubble-relay                                      1/1     1            1           109d
kube-system              hubble-ui                                         1/1     1            1           109d
kube-system              metrics-server                                    1/1     1            1           133d
kube-system              tetragon-operator                                 1/1     1            1           88d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           95d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           95d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           95d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           95d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           95d
monitoring               bgpalerter                                        1/1     1            1           93d
monitoring               monitoring-grafana                                2/2     2            2           110d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           132d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           132d
monitoring               snmp-exporter                                     1/1     1            1           95d
monitoring               thanos-query                                      2/2     2            2           96d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           132d
pihole                   pihole                                            1/1     1            1           108d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           96d
velero                   velero                                            1/1     1            1           112d
velero                   velero-ui                                         1/1     1            1           112d
well-known               well-known                                        1/1     1            1           90d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     112d
awx            my-awx-postgres-15                                     1/1     133d
cilium-spire   spire-server                                           1/1     109d
logging        loki                                                   1/1     88d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     110d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     110d
monitoring     thanos-compactor                                       1/1     96d
monitoring     thanos-store                                           2/2     96d
seaweedfs      seaweedfs-filer                                        2/2     97d
seaweedfs      seaweedfs-master                                       3/3     97d
seaweedfs      seaweedfs-volume                                       2/2     97d
synology-csi   synology-csi-controller                                1/1     110d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   109d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   109d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   109d
kube-system    tetragon                              7         7         7       7            7           <none>                   88d
logging        loki-canary                           4         4         4       4            4           <none>                   96d
logging        promtail                              7         7         7       7            7           <none>                   107d
monitoring     goldpinger                            7         7         7       7            7           <none>                   100d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   132d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   110d
velero         velero-node-agent                     4         4         4       4            4           <none>                   112d
```

---

*Full cluster context dump - v3.1.0*
