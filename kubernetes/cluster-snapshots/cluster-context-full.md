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

**Generated:** 2025-12-07 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | HEALTHY | ✅ |
| Unhealthy Pods | 0 | ✅ |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 148 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.34.2 |
| CNI | Cilium 1.18.4 |
| Nodes | 9 total (3 control-plane, 6 workers) |
| Total Pods | 113 |

### Node Details (with Taints & Labels)

#### chzrh01k8s-node01
- **Role:** worker
- **IP:** 10.255.2.11
- **Status:** True
- **CPU:** 2 | **Memory:** 3907488Ki
- **Taints:** node-type=edge:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=, topology.kubernetes.io/region=ch-zrh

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

#### notrf01k8s-node01
- **Role:** worker
- **IP:** 10.255.3.11
- **Status:** True
- **CPU:** 2 | **Memory:** 3907488Ki
- **Taints:** node-type=edge:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=, topology.kubernetes.io/region=no-trf


---

## Anomalies & Issues

### Unhealthy Pods
_None - all pods are Running or Completed_

### High Restart Pods (>3 restarts)
- kube-system/etcd-nlk8s-ctrl01: 7 restarts
- kube-system/etcd-nlk8s-ctrl02: 5 restarts
- kube-system/etcd-nlk8s-ctrl03: 4 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 26 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 5 restarts
- kube-system/kube-apiserver-nlk8s-ctrl03: 5 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl01: 22 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl02: 10 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 14 restarts
- kube-system/kube-scheduler-nlk8s-ctrl01: 17 restarts
- kube-system/kube-scheduler-nlk8s-ctrl02: 12 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 13 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE      LAST SEEN   TYPE      REASON             OBJECT                                       MESSAGE
kube-system    33m         Warning   DNSConfigForming   pod/cilium-envoy-4vcbt                       Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
kube-system    32m         Warning   FailedMount        pod/clustermesh-apiserver-6bd685b5d9-85grz   MountVolume.SetUp failed for volume "etcd-admin-client" : secret "clustermesh-apiserver-admin-cert" not found
kube-system    32m         Warning   FailedMount        pod/clustermesh-apiserver-6bd685b5d9-85grz   MountVolume.SetUp failed for volume "etcd-server-secrets" : secret "clustermesh-apiserver-server-cert" not found
kube-system    32m         Warning   Unhealthy          pod/clustermesh-apiserver-6bd685b5d9-85grz   Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system    3m46s       Warning   DNSConfigForming   pod/cilium-kh6f8                             Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
kube-system    105s        Warning   DNSConfigForming   pod/cilium-envoy-6ws74                       Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
synology-csi   83s         Warning   DNSConfigForming   pod/synology-csi-node-n4rjm                  Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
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
chzrh01k8s-node01    111m         5%       844Mi           22%         
nlk8s-ctrl01   1667m        41%      2032Mi          53%         
nlk8s-ctrl02   770m         19%      2344Mi          58%         
nlk8s-ctrl03   253m         6%       2250Mi          59%         
nlk8s-node01    291m         3%       4147Mi          53%         
nlk8s-node02    726m         9%       4549Mi          58%         
nlk8s-node03    305m         3%       3381Mi          43%         
nlk8s-node04    274m         3%       3165Mi          40%         
notrf01k8s-node01    38m          1%       520Mi           13%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
velero                   velero-67f8666855-r2njp                                           425m         93Mi            
kube-system              etcd-nlk8s-ctrl02                                           232m         126Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                                 201m         1152Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 180m         1026Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                147m         886Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 138m         1340Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                131m         850Mi           
kube-system              cilium-djpbq                                                      123m         259Mi           
kube-system              cilium-wkt2t                                                      123m         148Mi           
kube-system              etcd-nlk8s-ctrl01                                           106m         152Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl03                                 138m         1340Mi          
awx                      my-awx-web-7bc5ccfbf4-bkrlp                                       6m           1208Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 201m         1152Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 180m         1026Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                147m         886Mi           
monitoring               monitoring-grafana-9ccf6f977-w47db                                9m           854Mi           
monitoring               monitoring-grafana-9ccf6f977-mhjwg                                15m          853Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                131m         850Mi           
awx                      my-awx-task-6f8f46478-wkz6j                                       21m          830Mi           
argocd                   argocd-application-controller-0                                   10m          370Mi           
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
argocd            argocd-application-controller                     1               N/A               0                     9d
argocd            argocd-applicationset-controller                  1               N/A               0                     9d
argocd            argocd-redis                                      1               N/A               0                     9d
argocd            argocd-repo-server                                1               N/A               1                     9d
argocd            argocd-server                                     1               N/A               1                     9d
awx               awx-postgres-pdb                                  1               N/A               0                     9d
awx               awx-task-pdb                                      1               N/A               0                     9d
awx               awx-web-pdb                                       1               N/A               0                     9d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     9d
kube-system       coredns-pdb                                       1               N/A               1                     9d
kube-system       metrics-server-pdb                                1               N/A               0                     9d
minio             minio-pdb                                         1               N/A               0                     9d
monitoring        monitoring-grafana                                1               N/A               1                     9d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     9d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     9d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     9d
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
| ClusterIP | 48 |
| NodePort | 9 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   31d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               32m
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 8d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                6d1h
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 8d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 8d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                          ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net     10.0.X.X   80, 443   11d
awx                    awx                    nginx   awx.example.net        10.0.X.X   80        10d
bentopdf               bentopdf               nginx   bentopdf.example.net   10.0.X.X   80        7d12h
kube-system            hubble-ui              nginx   hubble.example.net     10.0.X.X   80, 443   8d
kubernetes-dashboard   kubernetes-dashboard   nginx   k8s.example.net        10.0.X.X   80        10d
minio                  minio-console          nginx   minio.example.net      10.0.X.X   80        12d
monitoring             grafana                nginx   grafana.example.net    10.0.X.X   80        10d
pihole                 pihole-ingress         nginx   pihole.example.net     10.0.X.X   80        12d
velero                 velero-ui              nginx   velero.example.net     10.0.X.X   80        11d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   12d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   32d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   9d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   9d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   9d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   9d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   9d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   9d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   9d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   9d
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
daily-backup    Enabled   0 2 * * *   60m          11d   
weekly-backup   Enabled   0 3 * * 0   41s          11d   
```

### Recent Backups (last 5)
```
daily-backup-20251203020009    4d1h
daily-backup-20251204020010    3d1h
daily-backup-20251205020011    2d1h
daily-backup-20251206020012    25h
daily-backup-20251207020043    60m
```

---

## Helm Releases
```
NAME            	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd          	argocd                	3       	2025-11-29 02:18:52.98547378 +0000 UTC 	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager    	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium          	kube-system           	13      	2025-12-07 02:28:22.128086556 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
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
argocd                   Active   11d
awx                      Active   32d
bentopdf                 Active   7d12h
cert-manager             Active   6d7h
cilium-secrets           Active   8d
cilium-spire             Active   8d
default                  Active   33d
external-secrets         Active   7d7h
gitlab-agent-k8s-agent   Active   12d
ingress-nginx            Active   31d
kube-node-lease          Active   33d
kube-public              Active   33d
kube-system              Active   33d
kubernetes-dashboard     Active   32d
logging                  Active   6d13h
minio                    Active   12d
monitoring               Active   32d
nfs-provisioner          Active   31d
opentofu-ns              Active   31d
pihole                   Active   12d
production               Active   12d
synology-csi             Active   9d
velero                   Active   11d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           11d
argocd                   argocd-redis                                      1/1     1            1           11d
argocd                   argocd-repo-server                                2/2     2            2           11d
argocd                   argocd-server                                     2/2     2            2           11d
awx                      awx-operator-controller-manager                   1/1     1            1           32d
awx                      my-awx-task                                       1/1     1            1           32d
awx                      my-awx-web                                        1/1     1            1           32d
bentopdf                 bentopdf                                          1/1     1            1           7d12h
cert-manager             cert-manager                                      1/1     1            1           6d7h
cert-manager             cert-manager-cainjector                           1/1     1            1           6d7h
cert-manager             cert-manager-webhook                              1/1     1            1           6d7h
external-secrets         external-secrets                                  1/1     1            1           7d7h
external-secrets         external-secrets-cert-controller                  1/1     1            1           7d7h
external-secrets         external-secrets-webhook                          1/1     1            1           7d7h
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           12d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           31d
kube-system              cilium-operator                                   1/1     1            1           8d
kube-system              clustermesh-apiserver                             1/1     1            1           33m
kube-system              coredns                                           2/2     2            2           33d
kube-system              hubble-relay                                      1/1     1            1           8d
kube-system              hubble-ui                                         1/1     1            1           8d
kube-system              metrics-server                                    1/1     1            1           32d
kubernetes-dashboard     dashboard-metrics-scraper                         1/1     1            1           31d
kubernetes-dashboard     kubernetes-dashboard                              1/1     1            1           31d
minio                    minio                                             1/1     1            1           12d
monitoring               monitoring-grafana                                2/2     2            2           9d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           31d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           31d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           31d
pihole                   pihole                                            1/1     1            1           7d9h
velero                   velero                                            1/1     1            1           11d
velero                   velero-ui                                         1/1     1            1           11d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     11d
awx            my-awx-postgres-15                                     1/1     32d
cilium-spire   spire-server                                           1/1     8d
logging        loki                                                   1/1     6d12h
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     9d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     9d
synology-csi   synology-csi-controller                                1/1     9d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           9         9         9       9            9           <none>                   8d
kube-system    cilium                                9         9         9       9            9           kubernetes.io/os=linux   8d
kube-system    cilium-envoy                          9         9         9       9            9           kubernetes.io/os=linux   8d
logging        promtail                              7         7         7       7            7           <none>                   6d12h
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   31d
synology-csi   synology-csi-node                     9         9         9       9            9           <none>                   9d
velero         velero-node-agent                     4         4         4       4            4           <none>                   11d
```

---

*Full cluster context dump - v3.1.0*
