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

**Generated:** 2026-08-23 03:00:01 UTC  
**Host:** nlk8s-ctrl01  
**Script Version:** 3.1.0

---

## Health Summary

| Indicator | Value | Status |
|-----------|-------|--------|
| Cluster State | CRITICAL | ⚠️ |
| Unhealthy Pods | 24 | 🔴 |
| Pending PVCs | 0 | ✅ |
| Total Restarts | 618 | ⚠️ |

---

## Cluster Topology

| Property | Value |
|----------|-------|
| Kubernetes Version | v1.36.3 |
| CNI | Cilium 1.20.0 |
| Nodes | 7 total (3 control-plane, 4 workers) |
| Total Pods | 180 |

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
- **Status:** True
- **CPU:** 8 | **Memory:** 8001304Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node02
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8002312Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node03
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8002312Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01

#### nlk8s-node04
- **Role:** worker
- **IP:** 10.0.X.X
- **Status:** True
- **CPU:** 8 | **Memory:** 8002308Ki
- **Taints:** none
- **Key Labels:** beta.kubernetes.io/arch=amd64, beta.kubernetes.io/os=linux, kubernetes.io/arch=amd64, kubernetes.io/os=linux, node-role.kubernetes.io/worker=worker, topology.kubernetes.io/region=nl-lei, topology.kubernetes.io/zone=nl-lei-01


---

## Anomalies & Issues

### Unhealthy Pods
```
velero                   argocd-default-kopia-maintain-job-1787453380969-4pdlh             0/1   Error       0                 11m
velero                   argocd-default-kopia-maintain-job-1787453627773-wrv4c             0/1   Error       0                 7m14s
velero                   argocd-default-kopia-maintain-job-1787453927774-rxpvx             0/1   Error       0                 2m14s
velero                   awx-default-kopia-maintain-job-1787453343807-2jczf                0/1   Error       0                 11m
velero                   awx-default-kopia-maintain-job-1787453687051-cwd2w                0/1   Error       0                 6m14s
velero                   awx-default-kopia-maintain-job-1787453986039-tb6jb                0/1   Error       0                 75s
velero                   cilium-spire-default-kopia-maintain-job-1787453396996-cstbh       0/1   Error       0                 11m
velero                   cilium-spire-default-kopia-maintain-job-1787453644804-zfq82       0/1   Error       0                 6m57s
velero                   cilium-spire-default-kopia-maintain-job-1787453945808-5gn89       0/1   Error       0                 116s
velero                   gatus-default-kopia-maintain-job-1787453359848-j87xq              0/1   Error       0                 11m
velero                   gatus-default-kopia-maintain-job-1787453703088-q8mbf              0/1   Error       0                 5m58s
velero                   gatus-default-kopia-maintain-job-1787454005223-4zrmn              0/1   Error       0                 56s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787453364s2r62   0/1   Error       0                 11m
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787453708vmg8s   0/1   Error       0                 5m53s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787454013twtkt   0/1   Error       0                 48s
velero                   logging-default-kopia-maintain-job-1787453402059-l2pwm            0/1   Error       0                 10m
velero                   logging-default-kopia-maintain-job-1787453649852-24t77            0/1   Error       0                 6m52s
velero                   logging-default-kopia-maintain-job-1787453949842-4jp9f            0/1   Error       0                 112s
velero                   monitoring-default-kopia-maintain-job-1787453418118-gstwb         0/1   Error       0                 10m
velero                   monitoring-default-kopia-maintain-job-1787453665895-vwn4r         0/1   Error       0                 6m36s
velero                   monitoring-default-kopia-maintain-job-1787453965879-j6x52         0/1   Error       0                 96s
velero                   well-known-default-kopia-maintain-job-1787453327772-nb468         0/1   Error       0                 12m
velero                   well-known-default-kopia-maintain-job-1787453671016-nkhz4         0/1   Error       0                 6m30s
velero                   well-known-default-kopia-maintain-job-1787453969997-b8j27         0/1   Error       0                 91s
```

#### Unhealthy Pod Details

**velero/argocd-default-kopia-maintain-job-1787453380969-4pdlh:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  11m   default-scheduler  Successfully assigned velero/argocd-default-kopia-maintain-job-1787453380969-4pdlh to nlk8s-node04
  Normal  Pulled     11m   kubelet            spec.containers{velero-repo-maintenance-container}: Container image "velero/velero:v1.17.1" already present on machine and can be accessed by the pod
  Normal  Created    11m   kubelet            spec.containers{velero-repo-maintenance-container}: Container created
  Normal  Started    11m   kubelet            spec.containers{velero-repo-maintenance-container}: Container started
```

**velero/argocd-default-kopia-maintain-job-1787453627773-wrv4c:**
```
Events:
  Type    Reason     Age    From               Message
  ----    ------     ----   ----               -------
  Normal  Scheduled  7m13s  default-scheduler  Successfully assigned velero/argocd-default-kopia-maintain-job-1787453627773-wrv4c to nlk8s-node04
  Normal  Pulled     7m13s  kubelet            spec.containers{velero-repo-maintenance-container}: Container image "velero/velero:v1.17.1" already present on machine and can be accessed by the pod
  Normal  Created    7m13s  kubelet            spec.containers{velero-repo-maintenance-container}: Container created
  Normal  Started    7m13s  kubelet            spec.containers{velero-repo-maintenance-container}: Container started
```

**velero/argocd-default-kopia-maintain-job-1787453927774-rxpvx:**
```
Events:
  Type    Reason     Age    From               Message
  ----    ------     ----   ----               -------
  Normal  Scheduled  2m13s  default-scheduler  Successfully assigned velero/argocd-default-kopia-maintain-job-1787453927774-rxpvx to nlk8s-node04
  Normal  Pulled     2m13s  kubelet            spec.containers{velero-repo-maintenance-container}: Container image "velero/velero:v1.17.1" already present on machine and can be accessed by the pod
  Normal  Created    2m13s  kubelet            spec.containers{velero-repo-maintenance-container}: Container created
  Normal  Started    2m13s  kubelet            spec.containers{velero-repo-maintenance-container}: Container started
```

**velero/awx-default-kopia-maintain-job-1787453343807-2jczf:**
```
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  11m   default-scheduler  Successfully assigned velero/awx-default-kopia-maintain-job-1787453343807-2jczf to nlk8s-node04
  Normal  Pulled     11m   kubelet            spec.containers{velero-repo-maintenance-container}: Container image "velero/velero:v1.17.1" already present on machine and can be accessed by the pod
  Normal  Created    11m   kubelet            spec.containers{velero-repo-maintenance-container}: Container created
  Normal  Started    11m   kubelet            spec.containers{velero-repo-maintenance-container}: Container started
```

**velero/awx-default-kopia-maintain-job-1787453687051-cwd2w:**
```
Events:
  Type    Reason     Age    From               Message
  ----    ------     ----   ----               -------
  Normal  Scheduled  6m14s  default-scheduler  Successfully assigned velero/awx-default-kopia-maintain-job-1787453687051-cwd2w to nlk8s-node04
  Normal  Pulled     6m14s  kubelet            spec.containers{velero-repo-maintenance-container}: Container image "velero/velero:v1.17.1" already present on machine and can be accessed by the pod
  Normal  Created    6m14s  kubelet            spec.containers{velero-repo-maintenance-container}: Container created
  Normal  Started    6m14s  kubelet            spec.containers{velero-repo-maintenance-container}: Container started
```

### High Restart Pods (>3 restarts)
- ingress-nginx/ingress-nginx-controller-8445475547-6zqqc: 42 restarts
- ingress-nginx/ingress-nginx-controller-8445475547-kr7kz: 41 restarts
- kube-system/clustermesh-apiserver-6c8cd7bb6f-ctst4: 64 restarts
- kube-system/kube-apiserver-nlk8s-ctrl01: 4 restarts
- kube-system/kube-scheduler-nlk8s-ctrl03: 4 restarts
- kube-system/tetragon-5gk99: 7 restarts
- kube-system/tetragon-75hdg: 8 restarts
- kube-system/tetragon-878gv: 8 restarts
- kube-system/tetragon-jz2b6: 6 restarts
- kube-system/tetragon-mdsn9: 23 restarts
- kube-system/tetragon-tbcc7: 8 restarts
- kube-system/tetragon-vbs6v: 16 restarts
- logging/promtail-5jr9j: 5 restarts
- logging/promtail-hp5sc: 8 restarts
- logging/promtail-ng69s: 5 restarts
- monitoring/monitoring-grafana-6c7c5dfd7b-xfrlh: 58 restarts
- monitoring/monitoring-kube-prometheus-operator-67d8d4c647-vwbbr: 12 restarts
- monitoring/monitoring-kube-state-metrics-75f9fff55b-4vfg6: 30 restarts
- monitoring/monitoring-prometheus-node-exporter-6dl8r: 175 restarts
- monitoring/monitoring-prometheus-node-exporter-6sc8j: 9 restarts
- monitoring/monitoring-prometheus-node-exporter-vgp6b: 4 restarts
- monitoring/monitoring-prometheus-node-exporter-wmcb8: 46 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-0: 46 restarts
- monitoring/prometheus-monitoring-kube-prometheus-prometheus-1: 10 restarts
- synology-csi/synology-csi-node-4nxcz: 6 restarts
- synology-csi/synology-csi-node-577mq: 12 restarts
- synology-csi/synology-csi-node-kxrjb: 17 restarts
- synology-csi/synology-csi-node-l72f8: 9 restarts
- synology-csi/synology-csi-node-ptwb8: 8 restarts
- synology-csi/synology-csi-node-sfdmg: 6 restarts
- synology-csi/synology-csi-node-zch7n: 24 restarts

### Pending PVCs
_None - all PVCs are Bound_

### Certificate Expiry (< 14 days)
_None - all certificates valid for 14+ days_

### Recent Warning Events
```
NAMESPACE       LAST SEEN   TYPE      REASON                 OBJECT                                                              MESSAGE
velero          60m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1787450387069                    Job has reached the specified backoff limit
velero          60m         Warning   BackoffLimitExceeded   job/gatus-default-kopia-maintain-job-1787450407110                  Job has reached the specified backoff limit
velero          60m         Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1787450412176   Job has reached the specified backoff limit
velero          57m         Warning   BackoffLimitExceeded   job/argocd-default-kopia-maintain-job-1787450627806                 Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/cilium-spire-default-kopia-maintain-job-1787450645036           Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/logging-default-kopia-maintain-job-1787450650153                Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1787450667205             Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/well-known-default-kopia-maintain-job-1787450672263             Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1787450688310                    Job has reached the specified backoff limit
velero          55m         Warning   BackoffLimitExceeded   job/gatus-default-kopia-maintain-job-1787450705385                  Job has reached the specified backoff limit
velero          55m         Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1787450710452   Job has reached the specified backoff limit
ingress-nginx   54m         Warning   BackOff                pod/ingress-nginx-controller-8445475547-kr7kz                       Back-off restarting failed container controller in pod ingress-nginx-controller-8445475547-kr7kz_ingress-nginx(bae45ef0-a240-422c-8022-ccfdc731cf5e)
ingress-nginx   54m         Warning   BackOff                pod/ingress-nginx-controller-8445475547-6zqqc                       Back-off restarting failed container controller in pod ingress-nginx-controller-8445475547-6zqqc_ingress-nginx(123adc09-b6ec-44f2-b0aa-4bb581315d2f)
monitoring      53m         Warning   Unhealthy              pod/monitoring-grafana-6c7c5dfd7b-xfrlh                             Readiness probe failed: Get "http://10.0.0.187:3000/api/health": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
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

**Secrets:**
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
NAME                 CPU(cores)   CPU(%)   MEMORY(bytes)   MEMORY(%)   
nlk8s-ctrl01   1293m        32%      2950Mi          37%         
nlk8s-ctrl02   1358m        33%      3120Mi          38%         
nlk8s-ctrl03   850m         21%      3262Mi          41%         
nlk8s-node01    627m         7%       6210Mi          79%         
nlk8s-node02    773m         9%       5095Mi          65%         
nlk8s-node03    1123m        14%      4425Mi          56%         
nlk8s-node04    1136m        14%      6269Mi          80%         
```

### Top 10 Pods by CPU
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
kube-system              kube-apiserver-nlk8s-ctrl02                                 505m         1512Mi          
velero                   velero-5f85656d87-zjvtg                                           490m         452Mi           
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                453m         2714Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 448m         1548Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                434m         2572Mi          
kube-system              etcd-nlk8s-ctrl02                                           247m         132Mi           
kube-system              cilium-7rvww                                                      226m         216Mi           
kube-system              tetragon-mdsn9                                                    215m         182Mi           
logging                  promtail-lphvc                                                    200m         70Mi            
ingress-nginx            ingress-nginx-controller-8445475547-6zqqc                         128m         115Mi           
Metrics server not available
```

### Top 10 Pods by Memory
```
NAMESPACE                NAME                                                              CPU(cores)   MEMORY(bytes)   
monitoring               prometheus-monitoring-kube-prometheus-prometheus-1                453m         2714Mi          
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                434m         2572Mi          
kube-system              kube-apiserver-nlk8s-ctrl03                                 448m         1548Mi          
kube-system              kube-apiserver-nlk8s-ctrl02                                 505m         1512Mi          
awx                      my-awx-task-756d768868-bslc2                                      20m          1482Mi          
awx                      my-awx-web-55ccb47b58-nzk8w                                       12m          1385Mi          
kube-system              kube-apiserver-nlk8s-ctrl01                                 78m          1258Mi          
logging                  loki-0                                                            92m          1018Mi          
seaweedfs                seaweedfs-filer-0                                                 40m          781Mi           
seaweedfs                seaweedfs-filer-1                                                 96m          755Mi           
Metrics server not available
```

### Resource Requests/Limits Summary
```
kube-system: CPU=2260m Mem=672Mi
monitoring: CPU=2160m Mem=10928Mi
awx: CPU=2105m Mem=3652Mi
seaweedfs: CPU=1200m Mem=7424Mi
ingress-nginx: CPU=1000m Mem=1024Mi
logging: CPU=850m Mem=2944Mi
argocd: CPU=750m Mem=1664Mi
velero: CPU=550m Mem=704Mi
kubernetes-dashboard: CPU=400m Mem=800Mi
cert-manager: CPU=100m Mem=224Mi
```

---

## Network & Security

### PodDisruptionBudgets
```
NAMESPACE         NAME                                              MIN AVAILABLE   MAX UNAVAILABLE   ALLOWED DISRUPTIONS   AGE
argocd            argocd-application-controller                     1               N/A               0                     268d
argocd            argocd-applicationset-controller                  1               N/A               0                     268d
argocd            argocd-redis                                      1               N/A               0                     268d
argocd            argocd-repo-server                                1               N/A               1                     268d
argocd            argocd-server                                     1               N/A               1                     268d
awx               awx-postgres-pdb                                  1               N/A               0                     268d
awx               awx-task-pdb                                      1               N/A               0                     268d
awx               awx-web-pdb                                       1               N/A               0                     268d
ingress-nginx     ingress-nginx-controller                          1               N/A               1                     268d
kube-system       coredns-pdb                                       1               N/A               1                     268d
kube-system       metrics-server-pdb                                1               N/A               0                     268d
monitoring        monitoring-grafana                                1               N/A               1                     133d
monitoring        monitoring-kube-prometheus-operator               1               N/A               0                     133d
monitoring        monitoring-kube-state-metrics                     1               N/A               0                     133d
nfs-provisioner   nfs-provisioner-nfs-subdir-external-provisioner   N/A             1                 1                     268d
seaweedfs         seaweedfs-filer                                   1               N/A               1                     154d
seaweedfs         seaweedfs-master                                  2               N/A               1                     154d
seaweedfs         seaweedfs-volume                                  1               N/A               1                     154d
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
| ClusterIP | 75 |
| NodePort | 6 |
| LoadBalancer | 6 |

### LoadBalancer Services
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   290d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               259d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 267d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                265d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 267d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 267d
```

### Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   270d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        269d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        266d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        160d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   249d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        254d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        253d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        258d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        269d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        253d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        254d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        271d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        255d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        255d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        270d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   248d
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
nfs-client                                cluster.local/nfs-provisioner-nfs-subdir-external-provisioner   Delete          Immediate           true                   271d
nfs-sc                                    kubernetes.io/no-provisioner                                    Retain          Immediate           true                   291d
synology-csi-iscsi-delete                 csi.san.synology.com                                            Delete          Immediate           true                   268d
synology-csi-iscsi-retain                 csi.san.synology.com                                            Retain          Immediate           true                   268d
synology-csi-nfs-delete                   csi.san.synology.com                                            Delete          Immediate           true                   268d
synology-csi-nfs-retain                   csi.san.synology.com                                            Retain          Immediate           true                   268d
synology-csi-nl-nas01-iscsi-delete   csi.san.synology.com                                            Delete          Immediate           true                   268d
synology-csi-nl-nas01-iscsi-retain   csi.san.synology.com                                            Retain          Immediate           true                   268d
synology-csi-smb-delete                   csi.san.synology.com                                            Delete          Immediate           true                   268d
synology-csi-smb-retain                   csi.san.synology.com                                            Retain          Immediate           true                   268d
```

---

## Operators & CRDs

### Key Custom Resource Counts
| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 17 |
| Certificates | 21 |
| ServiceMonitors | 31 |
| CiliumNetworkPolicies | 4 |
| Velero Schedules | 2 |

---

## Backup Status (Velero)

### Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          270d   false
weekly-backup   Enabled   0 3 * * 0   42s          270d   false
```

### Recent Backups (last 5)
```
daily-backup-20260819020018    4d1h
daily-backup-20260820020019    3d1h
daily-backup-20260821020030    2d1h
daily-backup-20260822020032    25h
daily-backup-20260823020048    60m
```

---

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	10      	2026-08-22 21:03:45.885765007 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	4       	2026-08-16 20:22:17.02474649 +0000 UTC 	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	23      	2026-08-16 19:52:42.423404071 +0000 UTC	deployed	cilium-1.20.0                         	1.20.0     
external-secrets    	external-secrets      	3       	2026-08-16 19:44:17.756739716 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	14      	2026-07-07 14:07:26.472035985 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	8       	2026-08-16 19:44:19.392287363 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	12      	2026-07-07 13:12:39.944244427 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
monitoring          	monitoring            	29      	2026-08-18 18:04:32.800582493 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	15      	2026-08-01 04:01:07.781707084 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

---

## Quick Reference

### All Namespaces
```
NAME                     STATUS   AGE
argocd                   Active   270d
awx                      Active   291d
bentopdf                 Active   266d
cert-manager             Active   265d
cilium-secrets           Active   267d
cilium-spire             Active   267d
default                  Active   292d
echo-server              Active   160d
external-secrets         Active   266d
gatus                    Active   249d
gitlab-agent-k8s-agent   Active   271d
ingress-nginx            Active   290d
kube-node-lease          Active   292d
kube-public              Active   292d
kube-system              Active   292d
kubernetes-dashboard     Active   253d
logging                  Active   265d
monitoring               Active   291d
nfs-provisioner          Active   290d
opentofu-ns              Active   290d
pihole                   Active   271d
production               Active   271d
seaweedfs                Active   255d
synology-csi             Active   268d
velero                   Active   270d
well-known               Active   248d
```

### All Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           270d
argocd                   argocd-notifications-controller                   1/1     1            1           161d
argocd                   argocd-redis                                      1/1     1            1           270d
argocd                   argocd-repo-server                                2/2     2            2           270d
argocd                   argocd-server                                     2/2     2            2           270d
awx                      awx-operator-controller-manager                   1/1     1            1           291d
awx                      my-awx-task                                       1/1     1            1           291d
awx                      my-awx-web                                        1/1     1            1           291d
bentopdf                 bentopdf                                          1/1     1            1           266d
cert-manager             cert-manager                                      1/1     1            1           265d
cert-manager             cert-manager-cainjector                           1/1     1            1           265d
cert-manager             cert-manager-webhook                              1/1     1            1           265d
echo-server              echo-server                                       1/1     1            1           160d
external-secrets         external-secrets                                  1/1     1            1           266d
external-secrets         external-secrets-cert-controller                  1/1     1            1           266d
external-secrets         external-secrets-webhook                          1/1     1            1           266d
gatus                    gatus                                             1/1     1            1           249d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           271d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           290d
kube-system              cilium-operator                                   1/1     1            1           267d
kube-system              clustermesh-apiserver                             1/1     1            1           259d
kube-system              coredns                                           2/2     2            2           292d
kube-system              hubble-relay                                      1/1     1            1           267d
kube-system              hubble-ui                                         1/1     1            1           267d
kube-system              metrics-server                                    1/1     1            1           291d
kube-system              tetragon-operator                                 1/1     1            1           246d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           253d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           253d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           253d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           253d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           253d
monitoring               bgpalerter                                        1/1     1            1           251d
monitoring               monitoring-grafana                                2/2     2            2           133d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           133d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           133d
monitoring               snmp-exporter                                     1/1     1            1           253d
monitoring               thanos-query                                      2/2     2            2           254d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           290d
pihole                   pihole                                            1/1     1            1           266d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           254d
velero                   velero                                            1/1     1            1           270d
velero                   velero-ui                                         1/1     1            1           270d
well-known               well-known                                        1/1     1            1           248d
```

### All StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     270d
awx            my-awx-postgres-15                                     1/1     291d
cilium-spire   spire-server                                           1/1     267d
logging        loki                                                   1/1     246d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     133d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     133d
monitoring     thanos-compactor                                       1/1     254d
monitoring     thanos-store                                           2/2     254d
seaweedfs      seaweedfs-filer                                        2/2     255d
seaweedfs      seaweedfs-master                                       3/3     255d
seaweedfs      seaweedfs-volume                                       2/2     23d
synology-csi   synology-csi-controller                                1/1     268d
```

### All DaemonSets
```
NAMESPACE      NAME                                  DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
cilium-spire   spire-agent                           7         7         7       7            7           <none>                   267d
kube-system    cilium                                7         7         7       7            7           kubernetes.io/os=linux   267d
kube-system    cilium-envoy                          7         7         7       7            7           kubernetes.io/os=linux   267d
kube-system    kube-proxy                            7         7         7       7            7           kubernetes.io/os=linux   6d11h
kube-system    tetragon                              7         7         7       7            7           <none>                   246d
logging        loki-canary                           4         4         4       4            4           <none>                   254d
logging        promtail                              7         7         7       7            7           <none>                   265d
monitoring     goldpinger                            7         7         7       7            7           <none>                   258d
monitoring     monitoring-prometheus-node-exporter   7         7         7       7            7           kubernetes.io/os=linux   133d
synology-csi   synology-csi-node                     7         7         7       7            7           <none>                   268d
velero         node-agent                            4         4         4       4            4           <none>                   25d
```

---

*Full cluster context dump - v3.1.0*
