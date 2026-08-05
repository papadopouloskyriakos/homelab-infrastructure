# K8s Cluster Context (Lite)
<!-- 
LLM: Compact cluster snapshot for quick analysis. Use cluster-context-full.md for deep troubleshooting.
-->

**Generated:** 2026-08-05 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **v3.1.0**

## Health: DEGRADED ⚠️

| Check | Value |
|-------|-------|
| Unhealthy Pods | 1 |
| Pending PVCs | 0 |
| Total Restarts | 3218 |

## Topology

- **K8s:** v1.34.2 | **CNI:** Cilium 1.19.5
- **Nodes:** 7 (3 control-plane, 4 workers)
- **Pods:** 192

### Nodes
- **nlk8s-ctrl01** (control-plane) 10.0.X.X | CPU:4 Mem:8005928Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl02** (control-plane) 10.0.X.X | CPU:4 Mem:8092Mi | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl03** (control-plane) 10.0.X.X | CPU:4 Mem:8006944Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-node01** (worker) 10.0.X.X | CPU:8 Mem:8005712Ki | Taints:none
- **nlk8s-node02** (worker) 10.0.X.X | CPU:8 Mem:8006756Ki | Taints:none
- **nlk8s-node03** (worker) 10.0.X.X | CPU:8 Mem:8006732Ki | Taints:none
- **nlk8s-node04** (worker) 10.0.X.X | CPU:8 Mem:8006740Ki | Taints:none

## Anomalies

### Unhealthy Pods
```
ingress-nginx            ingress-nginx-controller-8445475547-cz8k2                         0/1   OOMKilled   0                  28d
```

### High Restart Pods (>3)
argocd/argocd-repo-server-7dfc645f84-qxz64: 5 restarts
argocd/argocd-server-64dd47d8bf-fkr26: 36 restarts
awx/awx-operator-controller-manager-6ffdf98f6-hwvqf: 19 restarts
cilium-spire/spire-agent-49g4h: 28 restarts
cilium-spire/spire-agent-mdslp: 8 restarts
cilium-spire/spire-server-0: 17 restarts
gitlab-agent-k8s-agent/k8s-agent-gitlab-agent-v2-8c85f5d4b-ng8lb: 25 restarts
ingress-nginx/ingress-nginx-controller-8445475547-bwczk: 28 restarts
ingress-nginx/ingress-nginx-controller-8445475547-mxdrc: 30 restarts
kube-system/cilium-operator-6cdbfb68d7-z6v2x: 9 restarts
kube-system/clustermesh-apiserver-6c96779765-rmrzt: 43 restarts
kube-system/etcd-nlk8s-ctrl01: 64 restarts
kube-system/hubble-ui-6bb97d8894-nnkx5: 22 restarts
kube-system/kube-apiserver-nlk8s-ctrl01: 1999 restarts
kube-system/kube-apiserver-nlk8s-ctrl02: 58 restarts
kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
kube-system/kube-controller-manager-nlk8s-ctrl01: 109 restarts
kube-system/kube-controller-manager-nlk8s-ctrl02: 37 restarts
kube-system/kube-controller-manager-nlk8s-ctrl03: 93 restarts
kube-system/kube-scheduler-nlk8s-ctrl01: 38 restarts
kube-system/kube-scheduler-nlk8s-ctrl02: 35 restarts
kube-system/kube-scheduler-nlk8s-ctrl03: 40 restarts
kube-system/tetragon-75hdg: 6 restarts
kube-system/tetragon-878gv: 4 restarts
kube-system/tetragon-mdsn9: 18 restarts
kube-system/tetragon-tbcc7: 4 restarts
kube-system/tetragon-vbs6v: 14 restarts
kubernetes-dashboard/kubernetes-dashboard-kong-5c7f96dd9b-fgxd9: 14 restarts
logging/promtail-hp5sc: 7 restarts
logging/promtail-ng69s: 4 restarts
monitoring/goldpinger-25hf5: 45 restarts
monitoring/goldpinger-6dj9l: 25 restarts
monitoring/goldpinger-n2fzm: 8 restarts
monitoring/goldpinger-zxtb9: 6 restarts
monitoring/monitoring-kube-prometheus-operator-67d8d4c647-5955s: 39 restarts
monitoring/monitoring-kube-state-metrics-75f9fff55b-6cc8x: 7 restarts
monitoring/monitoring-prometheus-node-exporter-6dl8r: 174 restarts
monitoring/monitoring-prometheus-node-exporter-6sc8j: 7 restarts
monitoring/monitoring-prometheus-node-exporter-wmcb8: 43 restarts
monitoring/prometheus-monitoring-kube-prometheus-prometheus-0: 15 restarts
nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b4956jjmld: 53 restarts
synology-csi/synology-csi-node-577mq: 10 restarts
synology-csi/synology-csi-node-kxrjb: 14 restarts
synology-csi/synology-csi-node-l72f8: 4 restarts
synology-csi/synology-csi-node-ptwb8: 4 restarts
synology-csi/synology-csi-node-zch7n: 18 restarts

### Recent Warnings (5)
```
kube-system              40m         Warning   Unhealthy   pod/hubble-ui-6bb97d8894-nnkx5                                        Readiness probe failed: Get "http://10.0.3.69:8081/": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring               40m         Warning   Unhealthy   pod/monitoring-prometheus-node-exporter-wmcb8                         Readiness probe failed: Get "http://10.0.X.X:9100/": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
default                  40m         Warning   SystemOOM   node/nlk8s-node03                                                System OOM encountered, victim process: weed, pid: 4140003
monitoring               40m         Warning   Unhealthy   pod/monitoring-grafana-b54c68dbb-khbn6                                Liveness probe failed: HTTP probe failed with statuscode: 503
seaweedfs                40m         Warning   Unhealthy   pod/seaweedfs-filer-1                                                 Readiness probe failed: Get "http://10.0.3.38:8888/": dial tcp 10.0.3.38:8888: connect: connection refused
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
- cilium (cilium-1.19.5) in kube-system
- external-secrets (external-secrets-1.1.1) in external-secrets
- ingress-nginx (ingress-nginx-4.15.1) in ingress-nginx
- k8s-agent (gitlab-agent-2.28.0) in gitlab-agent-k8s-agent
- kubernetes-dashboard (kubernetes-dashboard-7.14.0) in kubernetes-dashboard
- loki (loki-6.55.0) in logging
- monitoring (kube-prometheus-stack-79.12.0) in monitoring
- nfs-provisioner (nfs-subdir-external-provisioner-4.0.18) in nfs-provisioner
- promtail (promtail-6.17.1) in logging
- seaweedfs (seaweedfs-4.0.401) in seaweedfs
- synology-csi (synology-csi-0.10.1) in synology-csi
- tetragon (tetragon-1.6.0) in kube-system

---
*Lite version - see cluster-context-full.md for complete details*
