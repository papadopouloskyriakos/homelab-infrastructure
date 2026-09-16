# K8s Cluster Context (Lite)
<!-- 
LLM: Compact cluster snapshot for quick analysis. Use cluster-context-full.md for deep troubleshooting.
-->

**Generated:** 2026-09-16 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **v3.1.0**

## Health: CRITICAL ⚠️

| Check | Value |
|-------|-------|
| Unhealthy Pods | 13 |
| Pending PVCs | 0 |
| Total Restarts | 8440 |

## Topology

- **K8s:** v1.36.3 | **CNI:** Cilium 1.20.0
- **Nodes:** 7 (3 control-plane, 4 workers)
- **Pods:** 179

### Nodes
- **nlk8s-ctrl01** (control-plane) 10.0.X.X | CPU:4 Mem:8002696Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl02** (control-plane) 10.0.X.X | CPU:4 Mem:8092Mi | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl03** (control-plane) 10.0.X.X | CPU:4 Mem:8003704Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-node01** (worker) 10.0.X.X | CPU:8 Mem:10054396Ki | Taints:none
- **nlk8s-node02** (worker) 10.0.X.X | CPU:8 Mem:10054404Ki | Taints:none
- **nlk8s-node03** (worker) 10.0.X.X | CPU:8 Mem:10054404Ki | Taints:none
- **nlk8s-node04** (worker) 10.0.X.X | CPU:8 Mem:10053376Ki | Taints:none

## Anomalies

### Unhealthy Pods
```
kube-system              kube-proxy-qn8md                                                  0/1   CrashLoopBackOff   6341 (4m43s ago)   30d
monitoring               meshsat-status-heartbeat-29823650-br6zj                           0/1   Error              0                  30h
monitoring               meshsat-status-heartbeat-29823651-g9znh                           0/1   Error              0                  30h
monitoring               meshsat-status-heartbeat-29823652-l8dsg                           0/1   Error              0                  30h
velero                   awx-default-kopia-maintain-job-1789526807466-tcmvv                0/1   Error              0                  14m
velero                   awx-default-kopia-maintain-job-1789527114497-lrwp4                0/1   Error              0                  8m58s
velero                   awx-default-kopia-maintain-job-1789527407468-chrcb                0/1   Error              0                  4m5s
velero                   monitoring-default-kopia-maintain-job-1789526815486-5q665         0/1   Error              0                  13m
velero                   monitoring-default-kopia-maintain-job-1789527118527-jj6bw         0/1   Error              0                  8m54s
velero                   monitoring-default-kopia-maintain-job-1789527411503-g7t8v         0/1   Error              0                  4m1s
velero                   pihole-default-kopia-maintain-job-1789526829839-n2w4f             0/1   Error              0                  13m
velero                   pihole-default-kopia-maintain-job-1789527107467-nvfqd             0/1   Error              0                  9m5s
velero                   pihole-default-kopia-maintain-job-1789527415524-796q8             0/1   Error              0                  3m57s
```

### High Restart Pods (>3)
awx/my-awx-task-756d768868-bslc2: 6 restarts
cilium-spire/spire-agent-2xj9z: 258 restarts
cilium-spire/spire-agent-bf7g7: 262 restarts
cilium-spire/spire-agent-hpld8: 259 restarts
cilium-spire/spire-agent-sm9xs: 259 restarts
cilium-spire/spire-agent-xk8cl: 258 restarts
cilium-spire/spire-agent-zqpt4: 262 restarts
kube-system/cilium-operator-84c4fb58c7-jlhkp: 4 restarts
kube-system/kube-apiserver-nlk8s-ctrl01: 9 restarts
kube-system/kube-apiserver-nlk8s-ctrl02: 7 restarts
kube-system/kube-controller-manager-nlk8s-ctrl02: 4 restarts
kube-system/kube-controller-manager-nlk8s-ctrl03: 4 restarts
kube-system/kube-proxy-qn8md: 6341 restarts
kube-system/kube-scheduler-nlk8s-ctrl03: 6 restarts
kube-system/tetragon-5gk99: 9 restarts
kube-system/tetragon-75hdg: 14 restarts
kube-system/tetragon-878gv: 8 restarts
kube-system/tetragon-jz2b6: 10 restarts
kube-system/tetragon-mdsn9: 30 restarts
kube-system/tetragon-tbcc7: 10 restarts
kube-system/tetragon-vbs6v: 16 restarts
logging/loki-canary-bbplf: 5 restarts
logging/promtail-5jr9j: 6 restarts
logging/promtail-br4rf: 4 restarts
logging/promtail-hp5sc: 8 restarts
logging/promtail-m2gzm: 5 restarts
logging/promtail-ng69s: 8 restarts
monitoring/goldpinger-fjpnh: 4 restarts
monitoring/monitoring-prometheus-node-exporter-6dl8r: 178 restarts
monitoring/monitoring-prometheus-node-exporter-6sc8j: 10 restarts
monitoring/monitoring-prometheus-node-exporter-88hp8: 5 restarts
monitoring/monitoring-prometheus-node-exporter-8bq88: 4 restarts
monitoring/monitoring-prometheus-node-exporter-vgp6b: 4 restarts
monitoring/monitoring-prometheus-node-exporter-wmcb8: 47 restarts
synology-csi/synology-csi-node-4nxcz: 8 restarts
synology-csi/synology-csi-node-kxrjb: 17 restarts
synology-csi/synology-csi-node-l72f8: 9 restarts
synology-csi/synology-csi-node-mrqzg: 6 restarts
synology-csi/synology-csi-node-ptwb8: 10 restarts
synology-csi/synology-csi-node-sfdmg: 10 restarts
synology-csi/synology-csi-node-zch7n: 30 restarts

### Recent Warnings (5)
```
velero                   8m51s       Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789527118527               Job has reached the specified backoff limit
kube-system              8m25s       Warning   Unhealthy              pod/kube-apiserver-nlk8s-ctrl01                                 Readiness probe failed: HTTP probe failed with statuscode: 500
velero                   4m2s        Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1789527407468                      Job has reached the specified backoff limit
velero                   3m58s       Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1789527411503               Job has reached the specified backoff limit
velero                   3m54s       Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1789527415524                   Job has reached the specified backoff limit
```

## Key Resources

### LoadBalancer Services
```
ingress-nginx/ingress-nginx-controller: 10.0.X.X -> 80:31689/TCP,443:30327/TCP
kube-system/clustermesh-apiserver: 10.0.X.X -> 2379:30462/TCP
kube-system/hubble-relay-lb: 10.0.X.X -> 80:30629/TCP
logging/promtail-syslog: 10.0.X.X -> 514:30623/TCP
pihole/pihole-dns-lb: 10.0.X.X -> 53:31803/UDP
pihole/pihole-dns-tcp-lb: 10.0.X.X -> 53:30438/TCP
```

### Ingresses
- argocd.example.net → argocd/argocd-server
- awx.example.net → awx/awx
- bentopdf.example.net → bentopdf/bentopdf
- echo.example.net → echo-server/echo-server
- nl-gatus.example.net → gatus/gatus
- nl-hubble.example.net → kube-system/hubble-ui
- nl-k8s.example.net → kubernetes-dashboard/kubernetes-dashboard
- goldpinger.example.net → monitoring/goldpinger
- grafana.example.net → monitoring/grafana
- nl-prometheus.example.net → monitoring/prometheus
- nl-thanos.example.net → monitoring/thanos-query
- pihole.example.net → pihole/pihole-ingress
- nl-seaweedfs.example.net → seaweedfs/seaweedfs-master
- nl-s3.example.net → seaweedfs/seaweedfs-s3
- velero.example.net → velero/velero-ui
- status.example.net,kyriakos.papadopoulos.tech → well-known/well-known

### Helm Releases
- argocd (argo-cd-7.7.10) in argocd
- cert-manager (cert-manager-v1.17.1) in cert-manager
- cilium (cilium-1.20.0) in kube-system
- cnpg (cloudnative-pg-0.29.0) in cnpg-system
- external-secrets (external-secrets-1.1.1) in external-secrets
- ingress-nginx (ingress-nginx-4.15.1) in ingress-nginx
- k8s-agent (gitlab-agent-2.28.0) in gitlab-agent-k8s-agent
- kubernetes-dashboard (kubernetes-dashboard-7.14.0) in kubernetes-dashboard
- loki (loki-6.55.0) in logging
- metrics-server (metrics-server-3.14.0) in kube-system
- monitoring (kube-prometheus-stack-79.12.0) in monitoring
- nfs-provisioner (nfs-subdir-external-provisioner-4.0.18) in nfs-provisioner
- promtail (promtail-6.17.1) in logging
- reloader (reloader-2.2.17) in reloader
- seaweedfs (seaweedfs-4.44.0) in seaweedfs
- synology-csi (synology-csi-0.10.1) in synology-csi
- tetragon (tetragon-1.6.0) in kube-system

---
*Lite version - see cluster-context-full.md for complete details*
