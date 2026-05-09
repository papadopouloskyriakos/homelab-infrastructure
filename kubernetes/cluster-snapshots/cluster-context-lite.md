# K8s Cluster Context (Lite)
<!-- 
LLM: Compact cluster snapshot for quick analysis. Use cluster-context-full.md for deep troubleshooting.
-->

**Generated:** 2026-05-09 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **v3.1.0**

## Health: HEALTHY ✅

| Check | Value |
|-------|-------|
| Unhealthy Pods | 0 |
| Pending PVCs | 0 |
| Total Restarts | 1791 |

## Topology

- **K8s:** v1.34.2 | **CNI:** Cilium 1.18.4
- **Nodes:** 7 (3 control-plane, 4 workers)
- **Pods:** 151

### Nodes
- **nlk8s-ctrl01** (control-plane) 10.0.X.X | CPU:4 Mem:8006932Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl02** (control-plane) 10.0.X.X | CPU:4 Mem:8092Mi | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl03** (control-plane) 10.0.X.X | CPU:4 Mem:8006944Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-node01** (worker) 10.0.X.X | CPU:8 Mem:8006752Ki | Taints:none
- **nlk8s-node02** (worker) 10.0.X.X | CPU:8 Mem:8006756Ki | Taints:none
- **nlk8s-node03** (worker) 10.0.X.X | CPU:8 Mem:8006732Ki | Taints:none
- **nlk8s-node04** (worker) 10.0.X.X | CPU:8 Mem:8006740Ki | Taints:none

## Anomalies

### Unhealthy Pods
_None_

### High Restart Pods (>3)
argocd/argocd-repo-server-7dfc645f84-nx2zg: 4 restarts
argocd/argocd-repo-server-7dfc645f84-xzfj5: 6 restarts
awx/awx-operator-controller-manager-f84fc744-drg2t: 9 restarts
cilium-spire/spire-agent-26mm7: 4 restarts
cilium-spire/spire-agent-jn2zt: 5 restarts
cilium-spire/spire-agent-lvrj5: 5 restarts
cilium-spire/spire-agent-xwbn2: 9 restarts
cilium-spire/spire-server-0: 9 restarts
kube-system/cilium-22zgh: 9 restarts
kube-system/cilium-envoy-cfv8x: 5 restarts
kube-system/cilium-envoy-mmfnj: 9 restarts
kube-system/cilium-gz5mp: 5 restarts
kube-system/cilium-operator-6b94496fcd-qwll4: 17 restarts
kube-system/etcd-nlk8s-ctrl01: 50 restarts
kube-system/kube-apiserver-nlk8s-ctrl01: 1078 restarts
kube-system/kube-apiserver-nlk8s-ctrl02: 57 restarts
kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
kube-system/kube-controller-manager-nlk8s-ctrl01: 97 restarts
kube-system/kube-controller-manager-nlk8s-ctrl02: 33 restarts
kube-system/kube-controller-manager-nlk8s-ctrl03: 83 restarts
kube-system/kube-scheduler-nlk8s-ctrl01: 33 restarts
kube-system/kube-scheduler-nlk8s-ctrl02: 28 restarts
kube-system/kube-scheduler-nlk8s-ctrl03: 28 restarts
kube-system/tetragon-878gv: 4 restarts
kube-system/tetragon-mdsn9: 18 restarts
kube-system/tetragon-tbcc7: 4 restarts
kube-system/tetragon-vbs6v: 10 restarts
logging/loki-0: 71 restarts
logging/promtail-hp5sc: 5 restarts
monitoring/bgpalerter-596d7b756b-dkn62: 17 restarts
monitoring/goldpinger-4fvxd: 10 restarts
monitoring/goldpinger-b44g9: 6 restarts
monitoring/goldpinger-cjzc4: 5 restarts
monitoring/goldpinger-f72lw: 6 restarts
monitoring/goldpinger-qs5xt: 5 restarts
monitoring/goldpinger-vtfpx: 8 restarts
monitoring/monitoring-grafana-9d45cc6d4-k2kh7: 75 restarts
monitoring/monitoring-grafana-9d45cc6d4-lbrsf: 76 restarts
monitoring/thanos-compactor-0: 5 restarts
seaweedfs/seaweedfs-filer-0: 4 restarts
seaweedfs/seaweedfs-volume-0: 5 restarts
seaweedfs/seaweedfs-volume-1: 11 restarts
synology-csi/synology-csi-node-kxrjb: 10 restarts
synology-csi/synology-csi-node-l72f8: 4 restarts
synology-csi/synology-csi-node-ptwb8: 4 restarts
synology-csi/synology-csi-node-zch7n: 18 restarts

### Recent Warnings (5)
```
kube-system   11m         Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01    Startup probe failed: Get "https://10.0.X.X:6443/livez": dial tcp 10.0.X.X:6443: connect: connection refused
kube-system   6m53s       Warning   Unhealthy   pod/etcd-nlk8s-ctrl01              Readiness probe failed: HTTP probe failed with statuscode: 503
kube-system   6m23s       Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01    Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system   3m16s       Warning   Unhealthy   pod/etcd-nlk8s-ctrl01              Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring    2m15s       Warning   Unhealthy   pod/bgpalerter-596d7b756b-dkn62          Liveness probe failed: Get "http://10.0.2.130:8011/status": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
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
- cilium (cilium-1.18.4) in kube-system
- external-secrets (external-secrets-1.1.1) in external-secrets
- ingress-nginx (ingress-nginx-4.14.0) in ingress-nginx
- k8s-agent (gitlab-agent-2.21.1) in gitlab-agent-k8s-agent
- kubernetes-dashboard (kubernetes-dashboard-7.14.0) in kubernetes-dashboard
- loki (loki-6.46.0) in logging
- monitoring (kube-prometheus-stack-79.10.0) in monitoring
- nfs-provisioner (nfs-subdir-external-provisioner-4.0.18) in nfs-provisioner
- promtail (promtail-6.17.1) in logging
- seaweedfs (seaweedfs-4.0.401) in seaweedfs
- synology-csi (synology-csi-0.10.1) in synology-csi
- tetragon (tetragon-1.6.0) in kube-system

---
*Lite version - see cluster-context-full.md for complete details*
