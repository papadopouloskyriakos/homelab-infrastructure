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

**Generated:** 2025-12-11 03:00:01 UTC  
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
| Nodes | 8 total (3 control-plane, 5 workers) |
| Total Pods | 124 |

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

#### notrf01k8s-node01
- **Role:** worker
- **IP:** 10.255.3.11
- **Status:** True
- **CPU:** 2 | **Memory:** 3907488Ki
- **Taints:** node-type=edge:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=, topology.kubernetes.io/region=no-trf, topology.kubernetes.io/zone=no-trf-01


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
- kube-system/kube-controller-manager-nlk8s-ctrl01: 23 restarts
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
NAMESPACE      LAST SEEN   TYPE      REASON             OBJECT                                  MESSAGE
kube-system    34m         Warning   Unhealthy          pod/kube-apiserver-nlk8s-ctrl01   Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system    116s        Warning   DNSConfigForming   pod/cilium-envoy-6ws74                  Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
kube-system    71s         Warning   DNSConfigForming   pod/cilium-knmg7                        Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
synology-csi   67s         Warning   DNSConfigForming   pod/synology-csi-node-n4rjm             Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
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

2/- **Deployment: monitoring-grafana** (2) → Ingress:goldpinger.example.net
1/- **Deployment: monitoring-kube-prometheus-operator** (1) → Ingress:goldpinger.example.net
1/- **Deployment: monitoring-kube-state-metrics** (1) → Ingress:goldpinger.example.net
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

### Namespace: `seaweedfs`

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


---

## Resource Analysis

### Node Utilization
```
NAME                 CPU(cores)   CPU(%)   MEMORY(bytes)   MEMORY(%)   
nlk8s-ctrl01   1486m        37%      2012Mi          53%         
nlk8s-ctrl02   739m         18%      2353Mi          58%         
nlk8s-ctrl03   295m         7%       2160Mi          56%         
nlk8s-node01    289m         3%       4995Mi          63%         
nlk8s-node02    224m         2%       4800Mi          61%         
nlk8s-node03    201m         2%       3575Mi          45%         
nlk8s-node04    291m         3%       3598Mi          46%         
notrf01k8s-node01    50m          2%       535Mi           14%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 226m         1120Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                197m         1368Mi          
kube-system              etcd-nlk8s-ctrl02                                           155m         127Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 147m         1355Mi          
kube-system              cilium-4z6rx                                                      132m         145Mi           
kube-system              cilium-mx7rj                                                      120m         183Mi           
kube-system              kube-apiserver-nlk8s-ctrl01                                 119m         1117Mi          
kube-system              hubble-ui-576dcd986f-wthq8                                        115m         197Mi           
kube-system              etcd-nlk8s-ctrl01                                           79m          113Mi           
kube-system              etcd-nlk8s-ctrl03                                           76m          118Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
awx                      my-awx-task-6f8f46478-wkz6j                                       25m          1486Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                54m          1388Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                197m         1368Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 147m         1355Mi          
awx                      my-awx-web-7bc5ccfbf4-bkrlp                                       6m           1211Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 226m         1120Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 119m         1117Mi          
monitoring               monitoring-grafana-9ccf6f977-mhjwg                                14m          699Mi           
monitoring               monitoring-grafana-9ccf6f977-w47db                                11m          690Mi           
logging                  loki-0                                                            18m          333Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
kube-system: CPU=2050m Mem=440Mi
awx: CPU=1855m Mem=3552Mi
monitoring: CPU=1280m Mem=4752Mi
seaweedfs: CPU=1100m Mem=2816Mi
ingress-nginx: CPU=1000m Mem=1024Mi
argocd: CPU=750m Mem=1664Mi
velero: CPU=550m Mem=704Mi
logging: CPU=450m Mem=704Mi
minio: CPU=100m Mem=256Mi
pihole: CPU=100m Mem=256Mi
```

---

## Network & Security

### PodDisruptionBudgets
```
NAMESPACE         NAME                                              MIN AVAILABLE   MAX UNAVAILABLE   ALLOWED DISRUPTIONS   AGE
argocd            argocd-application-controller                     1               N/A               0                     13d
argocd            argocd-applicationset-controller                  1               N/A               0                     13d
argocd            argocd-redis                                      1               N/A               0                     13d
argocd            argocd-repo-server                                1               N/A               1                     13d
argocd            argocd-server                                     1               N/A               1                     13d
awx               awx-postgres-pdb                                  1               N/A               0                     13d
awx               awx-task-pdb                                      1               N/A               0                     13d
awx               awx-web-pdb                                       1               N/A               0                     13d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     13d
kube-system       coredns-pdb                                       1               N/A               1                     13d
kube-system       metrics-server-pdb                                1               N/A               0                     13d
minio             minio-pdb                                         1               N/A               0                     13d
monitoring        monitoring-grafana                                1               N/A               1                     13d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     13d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     13d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     13d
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
| ClusterIP | 54 |
| NodePort | 9 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   35d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               4d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 12d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                10d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 12d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 12d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                              ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net         10.0.X.X   80, 443   15d
awx                    awx                    nginx    awx.example.net            10.0.X.X   80        14d
bentopdf               bentopdf               nginx    bentopdf.example.net       10.0.X.X   80        11d
kube-system            hubble-ui              nginx    hubble.example.net         10.0.X.X   80, 443   12d
kubernetes-dashboard   kubernetes-dashboard   nginx    k8s.example.net            10.0.X.X   80        14d
minio                  minio-console          nginx    minio.example.net          10.0.X.X   80        16d
monitoring             goldpinger             nginx    goldpinger.example.net     10.0.X.X   80        3d3h
monitoring             grafana                nginx    grafana.example.net        10.0.X.X   80        14d
pihole                 pihole-ingress         nginx    pihole.example.net         10.0.X.X   80        16d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net   10.0.X.X   80        3h9m
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net          10.0.X.X   80        3h9m
velero                 velero-ui              nginx    velero.example.net         10.0.X.X   80        15d
```

---

## Storage

| Metric | Count |
|--------|-------|
| StorageClasses | 10 |
| PersistentVolumes | 21 |
| PersistentVolumeClaims | 18 |

### StorageClasses
```
NAME                                      PROVISIONER                                                     RECLAIMPOLICY   VOLUMEBINDINGMODE   ALLOWVOLUMEEXPANSION   AGE
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   16d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   36d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   13d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   13d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   13d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   13d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   13d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   13d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   13d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   13d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 3 |
| External Secrets | 14 |
| Certificates | 1 |
| ServiceMonitors | 24 |
| CiliumNetworkPolicies | 2 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE   PAUSED
daily-backup    Enabled   0 2 * * *   60m          15d   
weekly-backup   Enabled   0 3 * * 0   4d           15d   
```

### Recent Backups (last 5)
```
daily-backup-20251207020043    4d1h
weekly-backup-20251207030043   4d
daily-backup-20251208020044    3d1h
daily-backup-20251209020045    2d1h
daily-backup-20251210020047    25h
```

---

## Helm Releases
```
NAME            	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd          	argocd                	3       	2025-11-29 02:18:52.98547378 +0000 UTC 	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager    	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium          	kube-system           	17      	2025-12-10 09:35:15.644914627 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets	external-secrets      	1       	2025-11-29 19:53:58.182715236 +0000 UTC	deployed	external-secrets-0.12.1               	v0.12.1    
ingress-nginx   	ingress-nginx         	6       	2025-11-30 20:29:39.171185711 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent       	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
loki            	logging               	2       	2025-12-01 01:16:24.090060483 +0000 UTC	deployed	loki-6.46.0                           	3.5.7      
monitoring      	monitoring            	17      	2025-12-01 21:21:45.662633308 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner 	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail        	logging               	4       	2025-12-01 01:45:36.092885959 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs       	seaweedfs             	1       	2025-12-11 00:12:58.814719121 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi    	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   15d
awx                      Active   36d
bentopdf                 Active   11d
cert-manager             Active   10d
cilium-secrets           Active   12d
cilium-spire             Active   12d
default                  Active   37d
external-secrets         Active   11d
gitlab-agent-k8s-agent   Active   16d
ingress-nginx            Active   35d
kube-node-lease          Active   37d
kube-public              Active   37d
kube-system              Active   37d
kubernetes-dashboard     Active   36d
logging                  Active   10d
minio                    Active   16d
monitoring               Active   36d
nfs-provisioner          Active   35d
opentofu-ns              Active   35d
pihole                   Active   16d
production               Active   16d
seaweedfs                Active   5h56m
synology-csi             Active   13d
velero                   Active   15d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           15d
argocd                   argocd-redis                                      1/1     1            1           15d
argocd                   argocd-repo-server                                2/2     2            2           15d
argocd                   argocd-server                                     2/2     2            2           15d
awx                      awx-operator-controller-manager                   1/1     1            1           36d
awx                      my-awx-task                                       1/1     1            1           36d
awx                      my-awx-web                                        1/1     1            1           36d
bentopdf                 bentopdf                                          1/1     1            1           11d
cert-manager             cert-manager                                      1/1     1            1           10d
cert-manager             cert-manager-cainjector                           1/1     1            1           10d
cert-manager             cert-manager-webhook                              1/1     1            1           10d
external-secrets         external-secrets                                  1/1     1            1           11d
external-secrets         external-secrets-cert-controller                  1/1     1            1           11d
external-secrets         external-secrets-webhook                          1/1     1            1           11d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           16d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           35d
kube-system              cilium-operator                                   1/1     1            1           12d
kube-system              clustermesh-apiserver                             1/1     1            1           4d
kube-system              coredns                                           2/2     2            2           37d
kube-system              hubble-relay                                      1/1     1            1           12d
kube-system              hubble-ui                                         1/1     1            1           12d
kube-system              metrics-server                                    1/1     1            1           36d
kubernetes-dashboard     dashboard-metrics-scraper                         1/1     1            1           35d
kubernetes-dashboard     kubernetes-dashboard                              1/1     1            1           35d
minio                    minio                                             1/1     1            1           16d
monitoring               monitoring-grafana                                2/2     2            2           13d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           35d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           35d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           35d
pihole                   pihole                                            1/1     1            1           11d
velero                   velero                                            1/1     1            1           15d
velero                   velero-ui                                         1/1     1            1           15d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     15d
awx            my-awx-postgres-15                                     1/1     36d
cilium-spire   spire-server                                           1/1     12d
logging        loki                                                   1/1     10d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     13d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     13d
seaweedfs      seaweedfs-filer                                        2/2     4h38m
seaweedfs      seaweedfs-master                                       3/3     4h38m
seaweedfs      seaweedfs-volume                                       2/2     4h38m
synology-csi   synology-csi-controller                                1/1     13d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           8         8         8       8            8           <none>                   12d
kube-system    cilium                                8         8         8       8            8           kubernetes.io/os=linux   12d
kube-system    cilium-envoy                          8         8         8       8            8           kubernetes.io/os=linux   12d
logging        promtail                              7         7         7       7            7           <none>                   10d
monitoring     goldpinger                            8         8         8       8            8           <none>                   3d3h
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   35d
synology-csi   synology-csi-node                     8         8         8       8            8           <none>                   13d
velero         velero-node-agent                     4         4         4       4            4           <none>                   15d
```

---

*Full cluster context dump - v3.1.0*
