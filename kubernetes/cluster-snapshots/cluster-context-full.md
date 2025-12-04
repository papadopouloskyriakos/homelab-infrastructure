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

**Generated:** 2025-12-04 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 264 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.34.2 |
| CNI | Cilium 1.18.4 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 104 |

### Node Details (with Taints & Labels)

#### nlk8s-ctrl01
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 3795Mi
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=

#### nlk8s-ctrl02
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 3996Mi
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=

#### nlk8s-ctrl03
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 3886092Ki
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=

#### nlk8s-node01
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006756Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker

#### nlk8s-node02
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006748Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker

#### nlk8s-node03
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006740Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker

#### nlk8s-node04
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8006752Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker


---

## Anomalies & Issues

### Unhealthy Pods
_None - all pods are Running or Completed_

### High Restart Pods (>3 restarts)
- awx/awx-operator-controller-manager-79499d9678-hr474: 6 restarts
- awx/my-awx-web-694487457f-9r975: 7 restarts
- kube-system/cilium-envoy-ntrv6: 4 restarts
- kube-system/cilium-operator-67ff4f447c-7zv95: 5 restarts
- kube-system/cilium-x58c7: 4 restarts
- kube-system/etcd-nlk8s-ctrl01: 7 restarts
- kube-system/etcd-nlk8s-ctrl02: 5 restarts
- kube-system/etcd-nlk8s-ctrl03: 4 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 24 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 5 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 5 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 22 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 10 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 14 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 17 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 12 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 13 restarts
- logging/promtail-j42hf: 4 restarts
- monitoring/monitoring-prometheus-node-exporter-95m6x: 5 restarts
- nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-855bd85b44jwmvk: 4 restarts
- synology-csi/synology-csi-node-465rx: 10 restarts
- synology-csi/synology-csi-node-5sj22: 8 restarts
- synology-csi/synology-csi-node-5tmgb: 10 restarts
- synology-csi/synology-csi-node-7ssk7: 10 restarts
- synology-csi/synology-csi-node-hmvnt: 14 restarts
- synology-csi/synology-csi-node-jw295: 8 restarts
- synology-csi/synology-csi-node-mx7bm: 8 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON      OBJECT                                  MESSAGE
kube-system   53m         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system   4m8s        Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Liveness probe failed: HTTP probe failed with statuscode: 500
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

### Namespace: `gitlab-agent-k8s-agent`

2/- **Deployment: k8s-agent-gitlab-agent-v2** (2)

### Namespace: `ingress-nginx`

2/- **Deployment: ingress-nginx-controller** (2)

### Namespace: `kubernetes-dashboard`

1/- **Deployment: dashboard-metrics-scraper** (1) → Svc:dashboard-metrics-scraper (ClusterIP) → Ingress:k8s.example.net
1/- **Deployment: kubernetes-dashboard** (1) → Svc:kubernetes-dashboard (NodePort) → Ingress:k8s.example.net

### Namespace: `logging`

- **StatefulSet: loki** (1/1)

**Storage:**
- PVC: storage-loki-0 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)

**Secrets:**
- ExternalSecret: loki-minio-credentials (SecretSynced)

### Namespace: `minio`

1/- **Deployment: minio** (1) → Svc:minio-api (NodePort) → Ingress:minio.example.net

**Storage:**
- PVC: minio-data-csi (1Ti, Bound, sc:synology-csi-nl-nas01-iscsi-retain)

**Secrets:**
- ExternalSecret: minio-credentials (SecretSynced)
- ExternalSecret: minio-snapshot-credentials (SecretSynced)

### Namespace: `monitoring`

2/- **Deployment: monitoring-grafana** (2) → Ingress:grafana.example.net
1/- **Deployment: monitoring-kube-prometheus-operator** (1) → Ingress:grafana.example.net
1/- **Deployment: monitoring-kube-state-metrics** (1) → Ingress:grafana.example.net
- **StatefulSet: alertmanager-monitoring-kube-prometheus-alertmanager** (2/2)
- **StatefulSet: prometheus-monitoring-kube-prometheus-prometheus** (2/2)

**Storage:**
- PVC: alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: monitoring-grafana (20Gi, Bound, sc:nfs-client)
- PVC: prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0 (200Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)
- PVC: prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1 (200Gi, Bound, sc:synology-csi-nl-nas01-iscsi-delete)

**Secrets:**
- ExternalSecret: monitoring-grafana (SecretSynced)

### Namespace: `nfs-provisioner`

1/- **Deployment: nfs-provisioner-nfs-subdir-external-provisioner** (1)

### Namespace: `pihole`

1/- **Deployment: pihole** (1) → Svc:pihole-dns-lb (LoadBalancer 10.0.X.X) → Ingress:pihole.example.net

**Storage:**
- PVC: pihole-data (1Gi, Bound, sc:nfs-client)

**Secrets:**
- ExternalSecret: pihole-credentials (SecretSynced)

### Namespace: `synology-csi`

- **StatefulSet: synology-csi-controller** (1/1)

### Namespace: `velero`

1/- **Deployment: velero** (1) → Svc:velero-ui (NodePort) → Ingress:velero.example.net
1/- **Deployment: velero-ui** (1) → Svc:velero-ui (NodePort) → Ingress:velero.example.net

**Secrets:**
- ExternalSecret: velero-repo-credentials (SecretSynced)
- ExternalSecret: velero-s3-credentials (SecretSynced)


---

## Resource Analysis

### Node Utilization
```
NAME                 CPU(cores)   CPU(%)   MEMORY(bytes)   MEMORY(%)   
nlk8s-ctrl01   1446m        36%      1704Mi          44%         
nlk8s-ctrl02   633m         15%      2369Mi          59%         
nlk8s-ctrl03   315m         7%       2142Mi          56%         
nlk8s-node01    116m         1%       2538Mi          32%         
nlk8s-node02    165m         2%       2456Mi          31%         
nlk8s-node03    368m         4%       4347Mi          55%         
nlk8s-node04    335m         4%       4226Mi          54%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                169m         982Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 165m         1316Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 158m         1008Mi          
kube-system              etcd-nlk8s-ctrl02                                           153m         115Mi           
kube-system              cilium-l2lvv                                                      104m         392Mi           
kube-system              cilium-88kc5                                                      97m          378Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                                 86m          748Mi           
kube-system              etcd-nlk8s-ctrl03                                           81m          117Mi           
kube-system              cilium-lhv26                                                      67m          284Mi           
kube-system              etcd-nlk8s-ctrl01                                           60m          110Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl03                                 165m         1316Mi          
awx                      my-awx-task-665479ff65-rns8g                                      19m          1241Mi          
awx                      my-awx-web-694487457f-9r975                                       6m           1213Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 158m         1008Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                169m         982Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                32m          919Mi           
monitoring               monitoring-grafana-6ff995d97c-hsfcm                               11m          873Mi           
monitoring               monitoring-grafana-6ff995d97c-f8rwv                               8m           863Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                                 86m          748Mi           
argocd                   argocd-application-controller-0                                   12m          403Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
kube-system: CPU=2050m Mem=440Mi
awx: CPU=1855m Mem=3552Mi
monitoring: CPU=1200m Mem=4496Mi
ingress-nginx: CPU=1000m Mem=1024Mi
argocd: CPU=750m Mem=1664Mi
velero: CPU=550m Mem=704Mi
logging: CPU=450m Mem=704Mi
minio: CPU=100m Mem=256Mi
pihole: CPU=100m Mem=256Mi
bentopdf: CPU=50m Mem=64Mi
```

---

## Network & Security

### PodDisruptionBudgets
```
NAMESPACE         NAME                                              MIN AVAILABLE   MAX UNAVAILABLE   ALLOWED DISRUPTIONS   AGE
argocd            argocd-application-controller                     1               N/A               0                     6d11h
argocd            argocd-applicationset-controller                  1               N/A               0                     6d11h
argocd            argocd-redis                                      1               N/A               0                     6d11h
argocd            argocd-repo-server                                1               N/A               1                     6d11h
argocd            argocd-server                                     1               N/A               1                     6d11h
awx               awx-postgres-pdb                                  1               N/A               0                     6d11h
awx               awx-task-pdb                                      1               N/A               0                     6d11h
awx               awx-web-pdb                                       1               N/A               0                     6d11h
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     6d11h
kube-system       coredns-pdb                                       1               N/A               1                     6d11h
kube-system       metrics-server-pdb                                1               N/A               0                     6d11h
minio             minio-pdb                                         1               N/A               0                     6d11h
monitoring        monitoring-grafana                                1               N/A               1                     6d11h
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     6d11h
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     6d11h
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     6d11h
```

### CiliumNetworkPolicies
- CiliumNetworkPolicies: 2
- CiliumClusterwideNetworkPolicies: 0

**Policies by namespace:**
- logging: 1 policies
- pihole: 1 policies

### Services by Type
| Type | Count |
|------|-------|
| ClusterIP | 47 |
| NodePort | 9 |
| LoadBalancer | 5 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   28d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 5d6h
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                3d1h
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 5d5h
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 5d5h
```

### Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                          ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net     10.0.X.X   80, 443   8d
awx                    awx                    nginx   awx.example.net        10.0.X.X   80        7d3h
bentopdf               bentopdf               nginx   bentopdf.example.net   10.0.X.X   80        4d12h
kube-system            hubble-ui              nginx   hubble.example.net     10.0.X.X   80, 443   5d12h
kubernetes-dashboard   kubernetes-dashboard   nginx   k8s.example.net        10.0.X.X   80        7d3h
minio                  minio-console          nginx   minio.example.net      10.0.X.X   80        9d
monitoring             grafana                nginx   grafana.example.net    10.0.X.X   80        7d3h
pihole                 pihole-ingress         nginx   pihole.example.net     10.0.X.X   80        9d
velero                 velero-ui              nginx   velero.example.net     10.0.X.X   80        8d
```

---

## Storage

| Metric | Count |
|--------|-------|
| StorageClasses | 10 |
| PersistentVolumes | 14 |
| PersistentVolumeClaims | 11 |

### StorageClasses
```
NAME                                      PROVISIONER                                                     RECLAIMPOLICY   VOLUMEBINDINGMODE   ALLOWVOLUMEEXPANSION   AGE
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   9d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   29d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   6d10h
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   6d10h
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   6d10h
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   6d10h
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   6d10h
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   6d10h
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   6d10h
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   6d10h
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 3 |
| External Secrets | 12 |
| Certificates | 1 |
| ServiceMonitors | 21 |
| CiliumNetworkPolicies | 2 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE   PAUSED
daily-backup    Enabled   0 2 * * *   61m          8d    
weekly-backup   Enabled   0 3 * * 0   4d           8d    
```

### Recent Backups (last 5)
```
weekly-backup-20251130030048   4d
test-creds-1764505956          3d14h
daily-backup-20251201020003    3d1h
daily-backup-20251202020008    2d1h
daily-backup-20251203020009    25h
```

---

## Helm Releases
```
NAME            	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd          	argocd                	3       	2025-11-29 02:18:52.98547378 +0000 UTC 	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager    	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium          	kube-system           	8       	2025-12-02 22:13:01.778472201 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets	external-secrets      	1       	2025-11-29 19:53:58.182715236 +0000 UTC	deployed	external-secrets-0.12.1               	v0.12.1    
ingress-nginx   	ingress-nginx         	6       	2025-11-30 20:29:39.171185711 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent       	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
loki            	logging               	2       	2025-12-01 01:16:24.090060483 +0000 UTC	deployed	loki-6.46.0                           	3.5.7      
monitoring      	monitoring            	17      	2025-12-01 21:21:45.662633308 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner 	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail        	logging               	4       	2025-12-01 01:45:36.092885959 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
synology-csi    	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   8d
awx                      Active   29d
bentopdf                 Active   4d12h
cert-manager             Active   3d7h
cilium-secrets           Active   5d13h
cilium-spire             Active   5d3h
default                  Active   30d
external-secrets         Active   4d7h
gitlab-agent-k8s-agent   Active   9d
ingress-nginx            Active   28d
kube-node-lease          Active   30d
kube-public              Active   30d
kube-system              Active   30d
kubernetes-dashboard     Active   29d
logging                  Active   3d13h
minio                    Active   9d
monitoring               Active   29d
nfs-provisioner          Active   28d
opentofu-ns              Active   28d
pihole                   Active   9d
production               Active   9d
synology-csi             Active   6d10h
velero                   Active   8d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           8d
argocd                   argocd-redis                                      1/1     1            1           8d
argocd                   argocd-repo-server                                2/2     2            2           8d
argocd                   argocd-server                                     2/2     2            2           8d
awx                      awx-operator-controller-manager                   1/1     1            1           29d
awx                      my-awx-task                                       1/1     1            1           29d
awx                      my-awx-web                                        1/1     1            1           29d
bentopdf                 bentopdf                                          1/1     1            1           4d12h
cert-manager             cert-manager                                      1/1     1            1           3d7h
cert-manager             cert-manager-cainjector                           1/1     1            1           3d7h
cert-manager             cert-manager-webhook                              1/1     1            1           3d7h
external-secrets         external-secrets                                  1/1     1            1           4d7h
external-secrets         external-secrets-cert-controller                  1/1     1            1           4d7h
external-secrets         external-secrets-webhook                          1/1     1            1           4d7h
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           9d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           28d
kube-system              cilium-operator                                   1/1     1            1           5d13h
kube-system              coredns                                           2/2     2            2           30d
kube-system              hubble-relay                                      1/1     1            1           5d13h
kube-system              hubble-ui                                         1/1     1            1           5d13h
kube-system              metrics-server                                    1/1     1            1           29d
kubernetes-dashboard     dashboard-metrics-scraper                         1/1     1            1           28d
kubernetes-dashboard     kubernetes-dashboard                              1/1     1            1           28d
minio                    minio                                             1/1     1            1           9d
monitoring               monitoring-grafana                                2/2     2            2           6d7h
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           28d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           28d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           28d
pihole                   pihole                                            1/1     1            1           4d9h
velero                   velero                                            1/1     1            1           8d
velero                   velero-ui                                         1/1     1            1           8d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     8d
awx            my-awx-postgres-15                                     1/1     29d
cilium-spire   spire-server                                           1/1     5d3h
logging        loki                                                   1/1     3d12h
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     6d7h
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     6d8h
synology-csi   synology-csi-controller                                1/1     6d10h
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   5d3h
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   5d13h
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   5d13h
logging        promtail                              7         7         7       7            7           <none>                   3d12h
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   28d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   6d10h
velero         velero-node-agent                     4         4         4       4            4           <none>                   8d
```

---

*Full cluster context dump - v3.1.0*
