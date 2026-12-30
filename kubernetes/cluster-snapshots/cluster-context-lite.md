# K8s Cluster Context (Lite)
<!-- 
LLM: Compact cluster snapshot for quick analysis. Use cluster-context-full.md for deep troubleshooting.
-->

**Generated:** 2026-12-30 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **v3.1.0**

## Health: CRITICAL ⚠️

| Check | Value |
|-------|-------|
| Unhealthy Pods | 12 |
| Pending PVCs | 0 |
| Total Restarts | 6154 |

## Topology

- **K8s:** v1.36.8 | **CNI:** Cilium 1.20.5
- **Nodes:** 7 (3 control-plane, 4 workers)
- **Pods:** 176

### Nodes
- **nlk8s-ctrl01** (control-plane) 10.0.X.X | CPU:4 Mem:8002628Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl02** (control-plane) 10.0.X.X | CPU:4 Mem:8092Mi | Taints:node-role.kubernetes.io/control-plane=:NoSchedule,node.kubernetes.io/unreachable=:NoSchedule,node.cilium.io/agent-not-ready=:NoSchedule,node.kubernetes.io/unreachable=:NoExecute
- **nlk8s-ctrl03** (control-plane) 10.0.X.X | CPU:4 Mem:8003648Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-node01** (worker) 10.0.X.X | CPU:8 Mem:10054396Ki | Taints:node.kubernetes.io/unschedulable=:NoSchedule,node.kubernetes.io/unreachable=:NoSchedule,node.cilium.io/agent-not-ready=:NoSchedule,node.kubernetes.io/unreachable=:NoExecute
- **nlk8s-node02** (worker) 10.0.X.X | CPU:8 Mem:10054348Ki | Taints:none
- **nlk8s-node03** (worker) 10.0.X.X | CPU:8 Mem:10054352Ki | Taints:none
- **nlk8s-node04** (worker) 10.0.X.X | CPU:8 Mem:10053328Ki | Taints:none

## Anomalies

### Unhealthy Pods
```
awx                      awx-operator-controller-manager-6ffdf98f6-8jv8s                   1/2   Error         479 (61m ago)     92d
cilium-spire             spire-agent-hrngt                                                 1/1   Terminating   20 (86d ago)      135d
cilium-spire             spire-agent-zqpt4                                                 1/1   Terminating   288 (86d ago)     135d
cnpg-system              cnpg-cloudnative-pg-6d8bdc546d-wzdfh                              0/1   Error         314 (24h ago)     92d
kube-system              cilium-c8kqc                                                      1/1   Terminating   12 (86d ago)      135d
kube-system              cilium-envoy-brdkr                                                1/1   Terminating   10 (86d ago)      135d
kube-system              cilium-envoy-dzx97                                                1/1   Terminating   12 (86d ago)      135d
kube-system              cilium-g5h5t                                                      1/1   Terminating   10 (86d ago)      135d
monitoring               meshsat-status-heartbeat-29971120-wht8x                           0/1   Error         0                 3d20h
monitoring               meshsat-status-heartbeat-29973718-4vhtp                           0/1   Error         0                 2d1h
monitoring               meshsat-status-heartbeat-29975916-94rtx                           0/1   Error         0                 12h
velero                   monitoring-default-kopia-maintain-job-1790197917279-s5f69         0/1   Error         0                 97d
```

### High Restart Pods (>3)
argocd/argocd-application-controller-0: 245 restarts
argocd/argocd-repo-server-7dfc645f84-hqhdh: 76 restarts
argocd/argocd-repo-server-7dfc645f84-xklbn: 5 restarts
argocd/argocd-server-64dd47d8bf-ntq7c: 36 restarts
awx/awx-operator-controller-manager-6ffdf98f6-8jv8s: 479 restarts
awx/my-awx-task-756d768868-bslc2: 11 restarts
awx/my-awx-web-f9c4bb98d-wcn4j: 10 restarts
backup-gateway/backup-gateway-55f78944f6-chbwm: 8 restarts
cert-manager/cert-manager-75944f484-k8x88: 89 restarts
cert-manager/cert-manager-cainjector-74f994b988-shnfp: 105 restarts
cert-manager/cert-manager-webhook-76ccbc5994-whqc8: 5 restarts
cilium-spire/spire-agent-2xj9z: 277 restarts
cilium-spire/spire-agent-bf7g7: 283 restarts
cilium-spire/spire-agent-hpld8: 280 restarts
cilium-spire/spire-agent-hrngt: 20 restarts
cilium-spire/spire-agent-xk8cl: 281 restarts
cilium-spire/spire-agent-zqpt4: 288 restarts
cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-wzdfh: 314 restarts
cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-zl8gc: 332 restarts
echo-server/echo-server-7b46895b56-bzhct: 7 restarts
external-secrets/external-secrets-cert-controller-7b5c8c9659-z4lhs: 5 restarts
external-secrets/external-secrets-webhook-57bfc8987-qw62w: 5 restarts
ingress-nginx/ingress-nginx-controller-8445475547-qjwpd: 5 restarts
kube-system/cilium-c8kqc: 12 restarts
kube-system/cilium-envoy-brdkr: 10 restarts
kube-system/cilium-envoy-dzx97: 12 restarts
kube-system/cilium-g5h5t: 10 restarts
kube-system/cilium-operator-67dd6bd4b-zgxvr: 69 restarts
kube-system/clustermesh-apiserver-f5d5d696d-ck7jn: 31 restarts
kube-system/coredns-589f44dc88-t2hc7: 5 restarts
kube-system/etcd-nlk8s-ctrl01: 7 restarts
kube-system/etcd-nlk8s-ctrl02: 11 restarts
kube-system/etcd-nlk8s-ctrl03: 77 restarts
kube-system/kube-apiserver-nlk8s-ctrl01: 5 restarts
kube-system/kube-apiserver-nlk8s-ctrl02: 18 restarts
kube-system/kube-apiserver-nlk8s-ctrl03: 4 restarts
kube-system/kube-controller-manager-nlk8s-ctrl01: 49 restarts
kube-system/kube-controller-manager-nlk8s-ctrl02: 20 restarts
kube-system/kube-controller-manager-nlk8s-ctrl03: 46 restarts
kube-system/kube-proxy-7jvns: 12 restarts
kube-system/kube-proxy-jvln5: 6 restarts
kube-system/kube-proxy-sg86x: 8 restarts
kube-system/kube-proxy-xhgkv: 6 restarts
kube-system/kube-scheduler-nlk8s-ctrl01: 49 restarts
kube-system/kube-scheduler-nlk8s-ctrl02: 12 restarts
kube-system/kube-scheduler-nlk8s-ctrl03: 44 restarts
kube-system/metrics-server-7f76dc54d5-gvlpm: 6 restarts
kube-system/tetragon-5gk99: 11 restarts
kube-system/tetragon-75hdg: 32 restarts
kube-system/tetragon-878gv: 9 restarts
kube-system/tetragon-jz2b6: 22 restarts
kube-system/tetragon-mdsn9: 44 restarts
kube-system/tetragon-tbcc7: 12 restarts
kube-system/tetragon-vbs6v: 28 restarts
kubernetes-dashboard/kubernetes-dashboard-auth-8f5d95bd5-fxp2n: 5 restarts
kubernetes-dashboard/kubernetes-dashboard-metrics-scraper-7685fd8b77-lvn4g: 5 restarts
kyverno/kyverno-admission-controller-584d7f7684-6k9gg: 416 restarts
kyverno/kyverno-reports-controller-7bbf4b866b-rq8pt: 431 restarts
logging/loki-0: 24 restarts
logging/loki-canary-bbplf: 14 restarts
logging/loki-canary-n69w2: 4 restarts
logging/loki-canary-xbmzr: 9 restarts
logging/loki-canary-zhxrk: 4 restarts
logging/promtail-5jr9j: 7 restarts
logging/promtail-94tkz: 4 restarts
logging/promtail-br4rf: 10 restarts
logging/promtail-hp5sc: 14 restarts
logging/promtail-lphvc: 4 restarts
logging/promtail-m2gzm: 13 restarts
logging/promtail-ng69s: 17 restarts
monitoring/bgpalerter-58f5bf6f67-fz5vj: 29 restarts
monitoring/goldpinger-fjpnh: 13 restarts
monitoring/goldpinger-gb4mq: 30 restarts
monitoring/goldpinger-rb96x: 11 restarts
monitoring/goldpinger-scljk: 7 restarts
monitoring/goldpinger-t8x65: 12 restarts
monitoring/monitoring-grafana-7d6c5795b8-6cvtn: 49 restarts
monitoring/monitoring-grafana-7d6c5795b8-vbrmn: 47 restarts
monitoring/monitoring-kube-prometheus-operator-67d8d4c647-dhmmb: 51 restarts
monitoring/monitoring-kube-state-metrics-75f9fff55b-prwns: 280 restarts
monitoring/monitoring-prometheus-node-exporter-6dl8r: 187 restarts
monitoring/monitoring-prometheus-node-exporter-6sc8j: 26 restarts
monitoring/monitoring-prometheus-node-exporter-88hp8: 13 restarts
monitoring/monitoring-prometheus-node-exporter-8bq88: 10 restarts
monitoring/monitoring-prometheus-node-exporter-vgp6b: 10 restarts
monitoring/monitoring-prometheus-node-exporter-wmcb8: 48 restarts
monitoring/prometheus-monitoring-kube-prometheus-prometheus-0: 5 restarts
monitoring/prometheus-monitoring-kube-prometheus-prometheus-1: 157 restarts
monitoring/thanos-compactor-0: 5 restarts
monitoring/thanos-query-5f9b54bf4-cjxr2: 5 restarts
monitoring/thanos-store-1: 6 restarts
nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-75b84759cfvtflq: 483 restarts
reloader/reloader-reloader-59cd5bfbd4-kndb5: 5 restarts
synology-csi/synology-csi-controller-0: 4 restarts
synology-csi/synology-csi-node-4nxcz: 10 restarts
synology-csi/synology-csi-node-kxrjb: 29 restarts
synology-csi/synology-csi-node-l72f8: 11 restarts
synology-csi/synology-csi-node-mrqzg: 24 restarts
synology-csi/synology-csi-node-ptwb8: 12 restarts
synology-csi/synology-csi-node-sfdmg: 22 restarts
synology-csi/synology-csi-node-zch7n: 47 restarts
velero/node-agent-54dn2: 10 restarts
velero/node-agent-sm5xl: 7 restarts
velero/velero-f7fc5f448-4tcfl: 5 restarts
well-known/well-known-7b9498f5f5-sf659: 5 restarts

### Recent Warnings (5)
```
kube-system              13s         Warning   Unhealthy         pod/kube-apiserver-nlk8s-ctrl03                                   Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system              8s          Warning   Unhealthy         pod/kube-apiserver-nlk8s-ctrl03                                   Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system              7s          Warning   Unhealthy         pod/kube-apiserver-nlk8s-ctrl01                                   Readiness probe failed: HTTP probe failed with statuscode: 500
monitoring               7s          Warning   Unhealthy         pod/monitoring-kube-state-metrics-75f9fff55b-prwns                      Liveness probe failed: HTTP probe failed with statuscode: 503
kube-system              5s          Warning   Unhealthy         pod/kube-scheduler-nlk8s-ctrl01                                   Readiness probe failed: Get "https://127.0.0.1:10259/readyz": dial tcp 127.0.0.1:10259: connect: connection refused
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
- velero.example.net → velero/velero-ui
- status.example.net,kyriakos.papadopoulos.tech → well-known/well-known

### Helm Releases
- argocd (argo-cd-7.7.10) in argocd
- cert-manager (cert-manager-v1.17.1) in cert-manager
- cilium (cilium-1.20.5) in kube-system
- cnpg (cloudnative-pg-0.29.0) in cnpg-system
- external-secrets (external-secrets-1.1.1) in external-secrets
- ingress-nginx (ingress-nginx-4.15.1) in ingress-nginx
- k8s-agent (gitlab-agent-2.28.0) in gitlab-agent-k8s-agent
- kubernetes-dashboard (kubernetes-dashboard-7.14.0) in kubernetes-dashboard
- kyverno (kyverno-3.9.1) in kyverno
- kyverno-policies (kyverno-policies-3.9.1) in kyverno
- loki (loki-6.55.0) in logging
- metrics-server (metrics-server-3.14.0) in kube-system
- monitoring (kube-prometheus-stack-79.12.0) in monitoring
- nfs-provisioner (nfs-subdir-external-provisioner-4.0.18) in nfs-provisioner
- promtail (promtail-6.17.1) in logging
- reloader (reloader-2.2.17) in reloader
- synology-csi (synology-csi-0.10.1) in synology-csi
- tetragon (tetragon-1.6.0) in kube-system

---
*Lite version - see cluster-context-full.md for complete details*
