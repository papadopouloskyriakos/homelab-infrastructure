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

**Generated:** 2026-07-26 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 2856 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.34.2 |
| CNI | Cilium 1.19.5 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 150 |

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
- awx/awx-operator-controller-manager-6ffdf98f6-hwvqf: 4 restarts
- cilium-spire/spire-agent-49g4h: 5 restarts
- cilium-spire/spire-agent-mdslp: 8 restarts
- kube-system/cilium-operator-6cdbfb68d7-z6v2x: 4 restarts
- kube-system/clustermesh-apiserver-6c96779765-rmrzt: 4 restarts
- kube-system/etcd-nlk8s-ctrl01: 64 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 1996 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 58 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 107 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 37 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 92 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 37 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 34 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 37 restarts
- kube-system/tetragon-75hdg: 6 restarts
- kube-system/tetragon-878gv: 4 restarts
- kube-system/tetragon-mdsn9: 18 restarts
- kube-system/tetragon-tbcc7: 4 restarts
- kube-system/tetragon-vbs6v: 14 restarts
- logging/promtail-hp5sc: 7 restarts
- logging/promtail-ng69s: 4 restarts
- monitoring/goldpinger-6dj9l: 25 restarts
- monitoring/goldpinger-zxtb9: 6 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 174 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 9 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b4956jjmld: 11 restarts
- synology-csi/synology-csi-node-577mq: 10 restarts
- synology-csi/synology-csi-node-kxrjb: 14 restarts
- synology-csi/synology-csi-node-l72f8: 4 restarts
- synology-csi/synology-csi-node-ptwb8: 4 restarts
- synology-csi/synology-csi-node-zch7n: 18 restarts
- velero/velero-node-agent-mwfzv: 4 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON      OBJECT                                  MESSAGE
kube-system   60m         Warning   Unhealthy   pod/etcd-nlk8s-ctrl01             Readiness probe failed: HTTP probe failed with statuscode: 503
kube-system   13m         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system   4m42s       Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Liveness probe failed: HTTP probe failed with statuscode: 500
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
nlk8s-ctrl01   1332m        33%      2714Mi          34%         
nlk8s-ctrl02   1360m        34%      3264Mi          40%         
nlk8s-ctrl03   312m         7%       2971Mi          38%         
nlk8s-node01    530m         6%       3303Mi          42%         
nlk8s-node02    1486m        18%      6317Mi          80%         
nlk8s-node03    494m         6%       6745Mi          86%         
nlk8s-node04    656m         8%       4577Mi          58%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 644m         1493Mi          
velero                   velero-67d7fc47fc-h9x82                                           467m         134Mi           
kube-system              etcd-nlk8s-ctrl02                                           277m         135Mi           
awx                      automation-job-31827-qxfp6                                        225m         74Mi            
kube-system              cilium-8v6d6                                                      215m         191Mi           
logging                  loki-0                                                            213m         1304Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 183m         1519Mi          
logging                  promtail-ng69s                                                    167m         190Mi           
kube-system              cilium-64v2f                                                      149m         186Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                140m         1497Mi          
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
seaweedfs                seaweedfs-filer-0                                                 30m          1690Mi          
awx                      my-awx-task-756d768868-k9sdd                                      29m          1664Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                113m         1580Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 183m         1519Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                140m         1497Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 644m         1493Mi          
awx                      my-awx-web-55ccb47b58-876cl                                       7m           1435Mi          
logging                  loki-0                                                            213m         1304Mi          
seaweedfs                seaweedfs-filer-1                                                 49m          1041Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 126m         963Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
monitoring: CPU=2160m Mem=9904Mi
awx: CPU=2105m Mem=3652Mi
kube-system: CPU=2060m Mem=472Mi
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
argocd            argocd-application-controller                     1               N/A               0                     240d
argocd            argocd-applicationset-controller                  1               N/A               0                     240d
argocd            argocd-redis                                      1               N/A               0                     240d
argocd            argocd-repo-server                                1               N/A               1                     240d
argocd            argocd-server                                     1               N/A               1                     240d
awx               awx-postgres-pdb                                  1               N/A               0                     240d
awx               awx-task-pdb                                      1               N/A               0                     240d
awx               awx-web-pdb                                       1               N/A               0                     240d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     240d
kube-system       coredns-pdb                                       1               N/A               1                     240d
kube-system       metrics-server-pdb                                1               N/A               0                     240d
monitoring        monitoring-grafana                                1               N/A               1                     105d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     105d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     105d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     240d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     126d
seaweedfs         seaweedfs-master                                  2               N/A               1                     126d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     126d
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
| ClusterIP | 71 |
| NodePort | 6 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   262d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               231d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 239d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                237d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 239d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 239d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   242d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        241d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        238d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        132d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   221d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        226d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        225d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        230d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        241d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        225d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        226d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        243d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        227d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        227d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        242d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   220d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   243d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   263d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   240d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   240d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   240d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   240d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   240d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   240d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   240d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   240d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 16 |
| Certificates | 21 |
| ServiceMonitors | 27 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          242d   
weekly-backup   Enabled   0 3 * * 0   42s          242d   
```

### Recent Backups (last 5)
```
daily-backup-20260717020018    3d19h
daily-backup-20260723020025    3d1h
daily-backup-20260724020026    2d1h
daily-backup-20260725020027    25h
daily-backup-20260726020029    60m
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
monitoring          	monitoring            	17      	2026-07-17 14:59:37.52907132 +0000 UTC 	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	9       	2026-07-07 02:57:34.790670101 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   242d
awx                      Active   263d
bentopdf                 Active   238d
cert-manager             Active   237d
cilium-secrets           Active   239d
cilium-spire             Active   239d
default                  Active   264d
echo-server              Active   132d
external-secrets         Active   238d
gatus                    Active   221d
gitlab-agent-k8s-agent   Active   243d
ingress-nginx            Active   262d
kube-node-lease          Active   264d
kube-public              Active   264d
kube-system              Active   264d
kubernetes-dashboard     Active   225d
logging                  Active   237d
monitoring               Active   263d
nfs-provisioner          Active   262d
opentofu-ns              Active   262d
pihole                   Active   243d
production               Active   243d
seaweedfs                Active   227d
synology-csi             Active   240d
velero                   Active   242d
well-known               Active   220d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           242d
argocd                   argocd-notifications-controller                   1/1     1            1           133d
argocd                   argocd-redis                                      1/1     1            1           242d
argocd                   argocd-repo-server                                2/2     2            2           242d
argocd                   argocd-server                                     2/2     2            2           242d
awx                      awx-operator-controller-manager                   1/1     1            1           263d
awx                      my-awx-task                                       1/1     1            1           263d
awx                      my-awx-web                                        1/1     1            1           263d
bentopdf                 bentopdf                                          1/1     1            1           238d
cert-manager             cert-manager                                      1/1     1            1           237d
cert-manager             cert-manager-cainjector                           1/1     1            1           237d
cert-manager             cert-manager-webhook                              1/1     1            1           237d
echo-server              echo-server                                       1/1     1            1           132d
external-secrets         external-secrets                                  1/1     1            1           238d
external-secrets         external-secrets-cert-controller                  1/1     1            1           238d
external-secrets         external-secrets-webhook                          1/1     1            1           238d
gatus                    gatus                                             1/1     1            1           221d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           243d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           262d
kube-system              cilium-operator                                   1/1     1            1           239d
kube-system              clustermesh-apiserver                             1/1     1            1           231d
kube-system              coredns                                           2/2     2            2           264d
kube-system              hubble-relay                                      1/1     1            1           239d
kube-system              hubble-ui                                         1/1     1            1           239d
kube-system              metrics-server                                    1/1     1            1           263d
kube-system              tetragon-operator                                 1/1     1            1           218d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           225d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           225d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           225d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           225d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           225d
monitoring               bgpalerter                                        1/1     1            1           223d
monitoring               monitoring-grafana                                2/2     2            2           105d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           105d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           105d
monitoring               snmp-exporter                                     1/1     1            1           225d
monitoring               thanos-query                                      2/2     2            2           226d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           262d
pihole                   pihole                                            1/1     1            1           238d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           226d
velero                   velero                                            1/1     1            1           242d
velero                   velero-ui                                         1/1     1            1           242d
well-known               well-known                                        1/1     1            1           220d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     242d
awx            my-awx-postgres-15                                     1/1     263d
cilium-spire   spire-server                                           1/1     239d
logging        loki                                                   1/1     218d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     105d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     105d
monitoring     thanos-compactor                                       1/1     226d
monitoring     thanos-store                                           2/2     226d
seaweedfs      seaweedfs-filer                                        2/2     227d
seaweedfs      seaweedfs-master                                       3/3     227d
seaweedfs      seaweedfs-volume                                       2/2     227d
synology-csi   synology-csi-controller                                1/1     240d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   239d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   239d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   239d
kube-system    tetragon                              7         7         7       7            7           <none>                   218d
logging        loki-canary                           4         4         4       4            4           <none>                   226d
logging        promtail                              7         7         7       7            7           <none>                   237d
monitoring     goldpinger                            7         7         7       7            7           <none>                   230d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   105d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   240d
velero         velero-node-agent                     4         4         4       4            4           <none>                   242d
```

---

*Full cluster context dump - v3.1.0*
