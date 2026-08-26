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

**Generated:** 2026-08-26 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | CRITICAL | ⚠️ |
| Unhealthy Pods | 36 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 1784 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.36.3 |
| CNI | Cilium 1.20.0 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 187 |

### Node Details (with Taints & Labels)

#### nlk8s-ctrl01
- **Role:** control-plane
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 4 | **Memory:** 8002696Ki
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
- **CPU:** 4 | **Memory:** 8003704Ki
- **Taints:** node-role.kubernetes.io/control-plane=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/control-plane=, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node01
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** Unknown
- **CPU:** 8 | **Memory:** 16246548Ki
- **Taints:** node.kubernetes.io/unreachable=:NoSchedule, node.kubernetes.io/unreachable=:NoExecute, node.cilium.io/agent-not-ready=:NoSchedule
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node02
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 10054404Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node03
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 10054404Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node04
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 12117776Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
```
argocd                   argocd-repo-server-7dfc645f84-5sh42                               1/1   Terminating        0                 31h
argocd                   argocd-repo-server-7dfc645f84-vqd64                               1/1   Terminating        0                 31h
awx                      awx-operator-controller-manager-6ffdf98f6-m9gvc                   2/2   Terminating        2 (17h ago)       31h
bentopdf                 bentopdf-85d6d55b9f-697tk                                         1/1   Terminating        0                 31h
cert-manager             cert-manager-webhook-76ccbc5994-t2h2n                             1/1   Terminating        0                 31h
cilium-spire             spire-agent-2xj9z                                                 0/1   CrashLoopBackOff   137 (32s ago)     9d
cilium-spire             spire-agent-bf7g7                                                 0/1   CrashLoopBackOff   139 (4m50s ago)   9d
cilium-spire             spire-agent-hpld8                                                 0/1   CrashLoopBackOff   138 (3m53s ago)   9d
cilium-spire             spire-agent-sm9xs                                                 0/1   CrashLoopBackOff   138 (3m11s ago)   9d
cilium-spire             spire-agent-xk8cl                                                 0/1   CrashLoopBackOff   137 (3m2s ago)    9d
cilium-spire             spire-agent-zqpt4                                                 0/1   CrashLoopBackOff   140 (81s ago)     9d
cilium-spire             spire-server-0                                                    2/2   Terminating        0                 31h
cnpg-system              cnpg-cloudnative-pg-6d8bdc546d-5s4w9                              1/1   Terminating        0                 31h
cnpg-system              cnpg-cloudnative-pg-6d8bdc546d-xtt94                              1/1   Terminating        1 (18h ago)       31h
external-secrets         external-secrets-54bf5f9b8b-fp6f8                                 1/1   Terminating        0                 31h
external-secrets         external-secrets-cert-controller-7b5c8c9659-nhsnq                 1/1   Terminating        0                 31h
external-secrets         external-secrets-webhook-57bfc8987-tqdf7                          1/1   Terminating        0                 31h
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2-766bfc86f5-5ltjp                        1/1   Terminating        0                 31h
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2-766bfc86f5-5skcf                        1/1   Terminating        0                 31h
ingress-nginx            ingress-nginx-controller-8445475547-7lbw5                         1/1   Terminating        0                 31h
ingress-nginx            ingress-nginx-controller-8445475547-jxm5f                         1/1   Terminating        0                 31h
kube-system              kube-proxy-qn8md                                                  0/1   CrashLoopBackOff   461 (4m27s ago)   9d
kube-system              tetragon-operator-f674b87f4-m54tx                                 1/1   Terminating        0                 31h
kubernetes-dashboard     kubernetes-dashboard-api-5579c66b6b-zvmrl                         1/1   Terminating        0                 31h
kubernetes-dashboard     kubernetes-dashboard-auth-8f5d95bd5-v5l8m                         1/1   Terminating        0                 31h
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper-7685fd8b77-6kw9f             1/1   Terminating        0                 31h
kubernetes-dashboard     kubernetes-dashboard-web-5c9f966b98-z5brs                         1/1   Terminating        0                 31h
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner-75b84759cfskglb   1/1   Terminating        2 (15h ago)       31h
pihole                   pihole-574d9db4c-qf5hk                                            1/1   Terminating        0                 31h
velero                   node-agent-55hgg                                                  1/1   Terminating        1 (31h ago)       31h
velero                   pihole-default-kopia-maintain-job-1787712389425-skjc9             0/1   Error              0                 14m
velero                   pihole-default-kopia-maintain-job-1787712689426-zs8nx             0/1   Error              0                 9m20s
velero                   pihole-default-kopia-maintain-job-1787712989426-rrq44             0/1   Error              0                 4m20s
velero                   velero-f7fc5f448-z2lbm                                            1/1   Terminating        0                 31h
velero                   velero-ui-687565868b-547hd                                        1/1   Terminating        0                 31h
well-known               well-known-7b9498f5f5-kn7br                                       1/1   Terminating        0                 31h
```

#### Unhealthy Pod Details

**argocd/argocd-repo-server-7dfc645f84-5sh42:**
```
Events:                      <none>
```

**argocd/argocd-repo-server-7dfc645f84-vqd64:**
```
Events:                      <none>
```

**awx/awx-operator-controller-manager-6ffdf98f6-m9gvc:**
```
Events:                      <none>
```

**bentopdf/bentopdf-85d6d55b9f-697tk:**
```
Events:                      <none>
```

**cert-manager/cert-manager-webhook-76ccbc5994-t2h2n:**
```
Events:                      <none>
```

### High Restart Pods (>3 restarts)
- awx/my-awx-task-756d768868-bslc2: 6 restarts
- cilium-spire/spire-agent-2xj9z: 137 restarts
- cilium-spire/spire-agent-bf7g7: 139 restarts
- cilium-spire/spire-agent-hpld8: 138 restarts
- cilium-spire/spire-agent-sm9xs: 138 restarts
- cilium-spire/spire-agent-xk8cl: 137 restarts
- cilium-spire/spire-agent-zqpt4: 140 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 4 restarts
- kube-system/kube-apiserver-nlk8s-ctrl02: 6 restarts
- kube-system/kube-controller-manager-nlk8s-ctrl03: 4 restarts
- kube-system/kube-proxy-qn8md: 461 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 5 restarts
- kube-system/tetragon-5gk99: 9 restarts
- kube-system/tetragon-75hdg: 10 restarts
- kube-system/tetragon-878gv: 8 restarts
- kube-system/tetragon-jz2b6: 8 restarts
- kube-system/tetragon-mdsn9: 27 restarts
- kube-system/tetragon-tbcc7: 10 restarts
- kube-system/tetragon-vbs6v: 16 restarts
- logging/promtail-5jr9j: 6 restarts
- logging/promtail-hp5sc: 8 restarts
- logging/promtail-m2gzm: 4 restarts
- logging/promtail-ng69s: 6 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 176 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 10 restarts
- monitoring/monitoring-prometheus-node-exporter-88hp8: 4 restarts
- monitoring/monitoring-prometheus-node-exporter-vgp6b: 4 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 47 restarts
- synology-csi/synology-csi-node-4nxcz: 8 restarts
- synology-csi/synology-csi-node-kxrjb: 17 restarts
- synology-csi/synology-csi-node-l72f8: 9 restarts
- synology-csi/synology-csi-node-ptwb8: 10 restarts
- synology-csi/synology-csi-node-sfdmg: 8 restarts
- synology-csi/synology-csi-node-zch7n: 27 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE      LAST SEEN   TYPE      REASON                 OBJECT                                                MESSAGE
kube-system    60m         Warning   Unhealthy              pod/etcd-nlk8s-ctrl01                           Readiness probe failed: HTTP probe failed with statuscode: 503
velero         59m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1787709689419   Job has reached the specified backoff limit
logging        55m         Warning   Unhealthy              pod/promtail-94tkz                                    Readiness probe failed: Get "http://10.0.3.222:3101/ready": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
logging        55m         Warning   Unhealthy              pod/promtail-5jr9j                                    Readiness probe failed: Get "http://10.0.6.174:3101/ready": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
velero         54m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1787709989420   Job has reached the specified backoff limit
cilium-spire   52m         Warning   Unhealthy              pod/spire-agent-2xj9z                                 Readiness probe failed: HTTP probe failed with statuscode: 500
velero         49m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1787710289421   Job has reached the specified backoff limit
velero         44m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1787710589421   Job has reached the specified backoff limit
velero         39m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1787710889422   Job has reached the specified backoff limit
velero         34m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1787711189423   Job has reached the specified backoff limit
cilium-spire   31m         Warning   Unhealthy              pod/spire-agent-zqpt4                                 Readiness probe failed: Get "http://10.0.X.X:4251/ready": dial tcp 10.0.X.X:4251: connect: connection refused
velero         29m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1787711489424   Job has reached the specified backoff limit
cilium-spire   28m         Warning   Unhealthy              pod/spire-agent-bf7g7                                 Readiness probe failed: HTTP probe failed with statuscode: 500
cilium-spire   27m         Warning   Unhealthy              pod/spire-agent-hpld8                                 Readiness probe failed: HTTP probe failed with statuscode: 500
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
- ExternalSecret: awx-pg-dump-s3 (SecretSynced)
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

- **StatefulSet: spire-server** (/1)

**Storage:**
- PVC: spire-data-spire-server-0 (1Gi, Bound, sc:nfs-client)

### Namespace: `cnpg-system`

2/- **Deployment: cnpg-cloudnative-pg** (2)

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

- **StatefulSet: loki** (/1)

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
- ExternalSecret: monitoring-openobserve-ro (SecretSynced)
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
- PVC: data-seaweedfs-volume-0 (1000Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: data-seaweedfs-volume-1 (1000Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: seaweedfs-filer-meta-1 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)
- PVC: seaweedfs-filer-meta-2 (10Gi, Bound, sc:synology-csi-nl-nas01-iscsi-retain)

**Secrets:**
- ExternalSecret: seaweedfs-filer-meta-backup-s3 (SecretSynced)
- ExternalSecret: seaweedfs-read-canary-s3 (SecretSynced)
- ExternalSecret: seaweedfs-s3-config (SecretSynced)

### Namespace: `synology-csi`

- **StatefulSet: synology-csi-controller** (1/1)

### Namespace: `velero`

1/- **Deployment: velero** (1) → Svc:velero-metrics (ClusterIP) → Ingress:velero.example.net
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
NAME                 CPU(cores)   CPU(%)      MEMORY(bytes)   MEMORY(%)   
nlk8s-ctrl01   1458m        36%         3210Mi          41%         
nlk8s-ctrl02   644m         16%         3736Mi          46%         
nlk8s-ctrl03   425m         10%         3405Mi          43%         
nlk8s-node02    522m         6%          5520Mi          56%         
nlk8s-node03    1294m        16%         6912Mi          70%         
nlk8s-node04    1161m        14%         7259Mi          61%         
nlk8s-node01    <unknown>    <unknown>   <unknown>       <unknown>   
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                756m         3286Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                700m         3414Mi          
seaweedfs                seaweedfs-volume-0                                                314m         334Mi           
seaweedfs                seaweedfs-volume-1                                                261m         189Mi           
kube-system              tetragon-mdsn9                                                    256m         501Mi           
kube-system              kube-apiserver-nlk8s-ctrl03                                 178m         1787Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 153m         1593Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 123m         1540Mi          
ingress-nginx            ingress-nginx-controller-8445475547-tk9lm                         112m         127Mi           
kube-system              cilium-7rvww                                                      110m         346Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                700m         3414Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                756m         3286Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 178m         1787Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 153m         1593Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 123m         1540Mi          
awx                      my-awx-task-756d768868-bslc2                                      19m          1438Mi          
awx                      my-awx-web-f9c4bb98d-wcn4j                                        6m           1401Mi          
monitoring               monitoring-grafana-7d6c5795b8-6rh4q                               10m          710Mi           
monitoring               monitoring-grafana-7d6c5795b8-6cvtn                               9m           692Mi           
seaweedfs                seaweedfs-filer-0                                                 16m          686Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
kube-system: CPU=2270m Mem=704Mi
monitoring: CPU=2160m Mem=10928Mi
ingress-nginx: CPU=2000m Mem=2048Mi
awx: CPU=1910m Mem=3648Mi
seaweedfs: CPU=1450m Mem=8128Mi
argocd: CPU=950m Mem=2176Mi
logging: CPU=850m Mem=2944Mi
kubernetes-dashboard: CPU=800m Mem=1600Mi
velero: CPU=700m Mem=1152Mi
cnpg-system: CPU=200m Mem=512Mi
```

---

## Network & Security

### PodDisruptionBudgets
```
NAMESPACE         NAME                                              MIN AVAILABLE   MAX UNAVAILABLE   ALLOWED DISRUPTIONS   AGE
argocd            argocd-application-controller                     1               N/A               0                     271d
argocd            argocd-applicationset-controller                  1               N/A               0                     271d
argocd            argocd-redis                                      1               N/A               0                     271d
argocd            argocd-repo-server                                1               N/A               1                     271d
argocd            argocd-server                                     1               N/A               1                     271d
awx               awx-postgres-pdb                                  1               N/A               0                     271d
awx               awx-task-pdb                                      1               N/A               0                     271d
awx               awx-web-pdb                                       1               N/A               0                     271d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     271d
kube-system       coredns-pdb                                       1               N/A               1                     271d
kube-system       metrics-server-pdb                                1               N/A               0                     271d
monitoring        monitoring-grafana                                1               N/A               1                     136d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     136d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     136d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     271d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     157d
seaweedfs         seaweedfs-filer-meta-primary                      1               N/A               0                     2d6h
seaweedfs         seaweedfs-master                                  2               N/A               1                     157d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     157d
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
| ClusterIP | 79 |
| NodePort | 6 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   293d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               262d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 270d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                268d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 270d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 270d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   273d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        272d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        269d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        163d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   252d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        257d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        256d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        261d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        272d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        256d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        257d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        274d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        258d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        258d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        273d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   251d
```

---

## Storage

| Metric | Count |
|--------|-------|
| StorageClasses | 10 |
| PersistentVolumes | 25 |
| PersistentVolumeClaims | 23 |

### StorageClasses
```
NAME                                      PROVISIONER                                                     RECLAIMPOLICY   VOLUMEBINDINGMODE   ALLOWVOLUMEEXPANSION   AGE
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   274d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   294d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   271d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   271d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   271d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   271d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   271d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   271d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   271d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   271d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 20 |
| Certificates | 22 |
| ServiceMonitors | 31 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          273d   false
weekly-backup   Enabled   0 3 * * 0   3d           273d   false
```

### Recent Backups (last 5)
```

```

---

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	10      	2026-08-22 21:03:45.885765007 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	4       	2026-08-16 20:22:17.02474649 +0000 UTC 	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	23      	2026-08-16 19:52:42.423404071 +0000 UTC	deployed	cilium-1.20.0                         	1.20.0     
cnpg                	cnpg-system           	1       	2026-08-23 18:35:22.841169369 +0000 UTC	deployed	cloudnative-pg-0.29.0                 	1.30.0     
external-secrets    	external-secrets      	3       	2026-08-16 19:44:17.756739716 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	14      	2026-07-07 14:07:26.472035985 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	8       	2026-08-16 19:44:19.392287363 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	12      	2026-07-07 13:12:39.944244427 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
monitoring          	monitoring            	35      	2026-08-25 22:59:17.970226763 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	17      	2026-08-23 22:17:02.237225062 +0000 UTC	deployed	seaweedfs-4.44.0                      	4.44       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   273d
awx                      Active   294d
bentopdf                 Active   269d
cert-manager             Active   268d
cilium-secrets           Active   270d
cilium-spire             Active   270d
cnpg-system              Active   2d8h
default                  Active   295d
echo-server              Active   163d
external-secrets         Active   269d
gatus                    Active   252d
gitlab-agent-k8s-agent   Active   274d
ingress-nginx            Active   293d
kube-node-lease          Active   295d
kube-public              Active   295d
kube-system              Active   295d
kubernetes-dashboard     Active   256d
logging                  Active   268d
monitoring               Active   294d
nfs-provisioner          Active   293d
opentofu-ns              Active   293d
pihole                   Active   274d
production               Active   274d
seaweedfs                Active   258d
synology-csi             Active   271d
velero                   Active   273d
well-known               Active   251d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           273d
argocd                   argocd-notifications-controller                   1/1     1            1           164d
argocd                   argocd-redis                                      1/1     1            1           273d
argocd                   argocd-repo-server                                2/2     2            2           273d
argocd                   argocd-server                                     2/2     2            2           273d
awx                      awx-operator-controller-manager                   1/1     1            1           294d
awx                      my-awx-task                                       1/1     1            1           294d
awx                      my-awx-web                                        1/1     1            1           294d
bentopdf                 bentopdf                                          1/1     1            1           269d
cert-manager             cert-manager                                      1/1     1            1           268d
cert-manager             cert-manager-cainjector                           1/1     1            1           268d
cert-manager             cert-manager-webhook                              1/1     1            1           268d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           2d8h
echo-server              echo-server                                       1/1     1            1           163d
external-secrets         external-secrets                                  1/1     1            1           269d
external-secrets         external-secrets-cert-controller                  1/1     1            1           269d
external-secrets         external-secrets-webhook                          1/1     1            1           269d
gatus                    gatus                                             1/1     1            1           252d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           274d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           293d
kube-system              cilium-operator                                   1/1     1            1           270d
kube-system              clustermesh-apiserver                             1/1     1            1           262d
kube-system              coredns                                           2/2     2            2           295d
kube-system              hubble-relay                                      1/1     1            1           270d
kube-system              hubble-ui                                         1/1     1            1           270d
kube-system              metrics-server                                    1/1     1            1           294d
kube-system              tetragon-operator                                 1/1     1            1           249d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           256d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           256d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           256d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           256d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           256d
monitoring               bgpalerter                                        1/1     1            1           254d
monitoring               monitoring-grafana                                2/2     2            2           136d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           136d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           136d
monitoring               snmp-exporter                                     1/1     1            1           256d
monitoring               thanos-query                                      2/2     2            2           257d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           293d
pihole                   pihole                                            1/1     1            1           269d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           257d
velero                   velero                                            1/1     1            1           273d
velero                   velero-ui                                         1/1     1            1           273d
well-known               well-known                                        1/1     1            1           251d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     273d
awx            my-awx-postgres-15                                     1/1     294d
cilium-spire   spire-server                                           0/1     270d
logging        loki                                                   0/1     249d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     136d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     136d
monitoring     thanos-compactor                                       1/1     257d
monitoring     thanos-store                                           2/2     257d
seaweedfs      seaweedfs-filer                                        2/2     258d
seaweedfs      seaweedfs-master                                       3/3     258d
seaweedfs      seaweedfs-volume                                       2/2     26d
synology-csi   synology-csi-controller                                1/1     271d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           6         6         0       6            0           <none>                   270d
kube-system    cilium                                7         7         6       7            6           kubernetes.io/os=linux   270d
kube-system    cilium-envoy                          7         7         6       7            6           kubernetes.io/os=linux   270d
kube-system    kube-proxy                            7         7         5       7            5           kubernetes.io/os=linux   9d
kube-system    tetragon                              6         6         6       6            6           <none>                   249d
logging        loki-canary                           3         3         3       3            3           <none>                   257d
logging        promtail                              6         6         6       6            6           <none>                   268d
monitoring     goldpinger                            6         6         6       6            6           <none>                   261d
monitoring     monitoring-prometheus-node-exporter   6         6         6       6            6           kubernetes.io/os=linux   136d
synology-csi   synology-csi-node                     7         7         6       7            6           <none>                   271d
velero         node-agent                            3         3         3       0            3           <none>                   28d
```

---

*Full cluster context dump - v3.1.0*
