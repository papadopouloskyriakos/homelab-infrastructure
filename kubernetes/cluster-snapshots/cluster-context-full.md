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

**Generated:** 2025-12-02 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 212 | ⚠️ |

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
- awx/my-awx-web-694487457f-9r975: 7 restarts
- kube-system/cilium-envoy-ntrv6: 4 restarts
- kube-system/cilium-x58c7: 4 restarts
- kube-system/etcd-nlk8s-ctrl01: 7 restarts
- kube-system/etcd-nlk8s-ctrl03: 4 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 20 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 5 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 19 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 8 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 13 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 15 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 9 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 11 restarts
- logging/promtail-j42hf: 4 restarts
- monitoring/monitoring-prometheus-node-exporter-95m6x: 5 restarts
- synology-csi/synology-csi-node-465rx: 10 restarts
- synology-csi/synology-csi-node-5sj22: 8 restarts
- synology-csi/synology-csi-node-5tmgb: 6 restarts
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
kube-system   15m         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Readiness probe failed: HTTP probe failed with statuscode: 500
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
nlk8s-ctrl01   1389m        34%      1771Mi          46%         
nlk8s-ctrl02   754m         18%      1618Mi          40%         
nlk8s-ctrl03   379m         9%       2069Mi          54%         
nlk8s-node01    126m         1%       2518Mi          32%         
nlk8s-node02    95m          1%       2340Mi          29%         
nlk8s-node03    434m         5%       4699Mi          60%         
nlk8s-node04    409m         5%       5163Mi          66%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                352m         826Mi           
kube-system              kube-apiserver-nlk8s-ctrl02                                 180m         847Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 180m         1170Mi          
kube-system              etcd-nlk8s-ctrl02                                           173m         74Mi            
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                139m         867Mi           
kube-system              cilium-lhv26                                                      115m         257Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                                 103m         979Mi           
kube-system              cilium-88kc5                                                      99m          228Mi           
kube-system              etcd-nlk8s-ctrl03                                           76m          127Mi           
kube-system              etcd-nlk8s-ctrl01                                           69m          129Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
awx                      my-awx-web-694487457f-9r975                                       5m           1264Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 180m         1170Mi          
awx                      my-awx-task-665479ff65-rns8g                                      19m          1052Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 103m         979Mi           
monitoring               monitoring-grafana-6ff995d97c-hsfcm                               8m           869Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                139m         867Mi           
monitoring               monitoring-grafana-6ff995d97c-f8rwv                               10m          862Mi           
kube-system              kube-apiserver-nlk8s-ctrl02                                 180m         847Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                352m         826Mi           
kube-system              cilium-kshc6                                                      59m          401Mi           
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
argocd            argocd-application-controller                     1               N/A               0                     4d11h
argocd            argocd-applicationset-controller                  1               N/A               0                     4d11h
argocd            argocd-redis                                      1               N/A               0                     4d11h
argocd            argocd-repo-server                                1               N/A               1                     4d11h
argocd            argocd-server                                     1               N/A               1                     4d11h
awx               awx-postgres-pdb                                  1               N/A               0                     4d11h
awx               awx-task-pdb                                      1               N/A               0                     4d11h
awx               awx-web-pdb                                       1               N/A               0                     4d11h
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     4d11h
kube-system       coredns-pdb                                       1               N/A               1                     4d11h
kube-system       metrics-server-pdb                                1               N/A               0                     4d11h
minio             minio-pdb                                         1               N/A               0                     4d11h
monitoring        monitoring-grafana                                1               N/A               1                     4d11h
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     4d11h
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     4d11h
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     4d11h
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
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   26d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 3d6h
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                25h
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 3d5h
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 3d5h
```

### Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                          ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net     10.0.X.X   80, 443   6d8h
awx                    awx                    nginx   awx.example.net        10.0.X.X   80        5d3h
bentopdf               bentopdf               nginx   bentopdf.example.net   10.0.X.X   80        2d12h
kube-system            hubble-ui              nginx   hubble.example.net     10.0.X.X   80, 443   3d12h
kubernetes-dashboard   kubernetes-dashboard   nginx   k8s.example.net        10.0.X.X   80        5d3h
minio                  minio-console          nginx   minio.example.net      10.0.X.X   80        7d1h
monitoring             grafana                nginx   grafana.example.net    10.0.X.X   80        5d3h
pihole                 pihole-ingress         nginx   pihole.example.net     10.0.X.X   80        7d22h
velero                 velero-ui              nginx   velero.example.net     10.0.X.X   80        6d7h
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   7d1h
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   27d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   4d10h
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   4d10h
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   4d10h
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   4d10h
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   4d10h
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   4d10h
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   4d10h
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   4d10h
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
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   61m          6d7h   
weekly-backup   Enabled   0 3 * * 0   2d           6d7h   
```

### Recent Backups (last 5)
```
daily-backup-20251129020047    3d1h
daily-backup-20251130020048    2d1h
weekly-backup-20251130030048   2d
test-creds-1764505956          38h
daily-backup-20251201020003    25h
```

---

## Helm Releases
```
NAME            	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd          	argocd                	3       	2025-11-29 02:18:52.98547378 +0000 UTC 	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager    	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium          	kube-system           	5       	2025-12-01 20:50:05.39787767 +0000 UTC 	deployed	cilium-1.18.4                         	1.18.4     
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
argocd                   Active   6d8h
awx                      Active   27d
bentopdf                 Active   2d12h
cert-manager             Active   31h
cilium-secrets           Active   3d13h
cilium-spire             Active   3d3h
default                  Active   28d
external-secrets         Active   2d7h
gitlab-agent-k8s-agent   Active   7d13h
ingress-nginx            Active   26d
kube-node-lease          Active   28d
kube-public              Active   28d
kube-system              Active   28d
kubernetes-dashboard     Active   27d
logging                  Active   37h
minio                    Active   7d1h
monitoring               Active   27d
nfs-provisioner          Active   26d
opentofu-ns              Active   26d
pihole                   Active   7d22h
production               Active   7d22h
synology-csi             Active   4d10h
velero                   Active   6d7h
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           6d8h
argocd                   argocd-redis                                      1/1     1            1           6d8h
argocd                   argocd-repo-server                                2/2     2            2           6d8h
argocd                   argocd-server                                     2/2     2            2           6d8h
awx                      awx-operator-controller-manager                   1/1     1            1           27d
awx                      my-awx-task                                       1/1     1            1           27d
awx                      my-awx-web                                        1/1     1            1           27d
bentopdf                 bentopdf                                          1/1     1            1           2d12h
cert-manager             cert-manager                                      1/1     1            1           31h
cert-manager             cert-manager-cainjector                           1/1     1            1           31h
cert-manager             cert-manager-webhook                              1/1     1            1           31h
external-secrets         external-secrets                                  1/1     1            1           2d7h
external-secrets         external-secrets-cert-controller                  1/1     1            1           2d7h
external-secrets         external-secrets-webhook                          1/1     1            1           2d7h
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           7d13h
ingress-nginx            ingress-nginx-controller                          2/2     2            2           26d
kube-system              cilium-operator                                   1/1     1            1           3d13h
kube-system              coredns                                           2/2     2            2           28d
kube-system              hubble-relay                                      1/1     1            1           3d13h
kube-system              hubble-ui                                         1/1     1            1           3d13h
kube-system              metrics-server                                    1/1     1            1           27d
kubernetes-dashboard     dashboard-metrics-scraper                         1/1     1            1           26d
kubernetes-dashboard     kubernetes-dashboard                              1/1     1            1           26d
minio                    minio                                             1/1     1            1           7d1h
monitoring               monitoring-grafana                                2/2     2            2           4d7h
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           26d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           26d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           26d
pihole                   pihole                                            1/1     1            1           2d9h
velero                   velero                                            1/1     1            1           6d7h
velero                   velero-ui                                         1/1     1            1           6d7h
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     6d8h
awx            my-awx-postgres-15                                     1/1     27d
cilium-spire   spire-server                                           1/1     3d3h
logging        loki                                                   1/1     36h
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     4d7h
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     4d8h
synology-csi   synology-csi-controller                                1/1     4d10h
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   3d3h
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   3d13h
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   3d13h
logging        promtail                              7         7         7       7            7           <none>                   36h
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   26d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   4d10h
velero         velero-node-agent                     4         4         4       4            4           <none>                   6d7h
```

---

*Full cluster context dump - v3.1.0*
