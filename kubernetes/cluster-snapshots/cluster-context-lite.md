# K8s Cluster Context (Lite)
<!-- 
LLM: Compact cluster snapshot for quick analysis. Use cluster-context-full.md for deep troubleshooting.
-->

**Generated:** 2026-12-04 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **v3.1.0**

## Health: DEGRADED ⚠️

| Check | Value |
|-------|-------|
| Unhealthy Pods | 5 |
| Pending PVCs | 0 |
| Total Restarts | 22088 |

## Topology

- **K8s:** v1.36.3 | **CNI:** Cilium 1.20.0
- **Nodes:** 7 (3 control-plane, 4 workers)
- **Pods:** 175

### Nodes
- **nlk8s-ctrl01** (control-plane) 10.0.X.X | CPU:4 Mem:8002620Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl02** (control-plane) 10.0.X.X | CPU:4 Mem:8092Mi | Taints:node-role.kubernetes.io/control-plane=:NoSchedule,node.kubernetes.io/unreachable=:NoSchedule,node.cilium.io/agent-not-ready=:NoSchedule,node.kubernetes.io/unreachable=:NoExecute
- **nlk8s-ctrl03** (control-plane) 10.0.X.X | CPU:4 Mem:8003648Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-node01** (worker) 10.0.X.X | CPU:8 Mem:10054396Ki | Taints:node.kubernetes.io/unschedulable=:NoSchedule,node.kubernetes.io/unreachable=:NoSchedule,node.cilium.io/agent-not-ready=:NoSchedule,node.kubernetes.io/unreachable=:NoExecute
- **nlk8s-node02** (worker) 10.0.X.X | CPU:8 Mem:10054348Ki | Taints:none
- **nlk8s-node03** (worker) 10.0.X.X | CPU:8 Mem:10054352Ki | Taints:none
- **nlk8s-node04** (worker) 10.0.X.X | CPU:8 Mem:10053332Ki | Taints:none

## Anomalies

### Unhealthy Pods
```
awx                      automation-job-46607-xc2gg                                        0/1   ContainerCreating   0                   0s
monitoring               meshsat-status-heartbeat-29937989-jsnv9                           0/1   Error               0                   20h
monitoring               meshsat-status-heartbeat-29938961-hzj5t                           0/1   Error               0                   4h20m
monitoring               meshsat-status-heartbeat-29938962-srw8k                           0/1   Error               0                   4h19m
velero                   monitoring-default-kopia-maintain-job-1790197917279-s5f69         0/1   Error               0                   71d
velero                   velero-ui-687565868b-b9xr7                                        0/1   CrashLoopBackOff    15534 (4m47s ago)   79d
```

### High Restart Pods (>3)
argocd/argocd-application-controller-0: 158 restarts
argocd/argocd-repo-server-7dfc645f84-hqhdh: 56 restarts
argocd/argocd-repo-server-7dfc645f84-xklbn: 4 restarts
argocd/argocd-server-64dd47d8bf-ntq7c: 29 restarts
awx/awx-operator-controller-manager-6ffdf98f6-8jv8s: 337 restarts
awx/my-awx-task-756d768868-bslc2: 11 restarts
awx/my-awx-web-f9c4bb98d-wcn4j: 10 restarts
backup-gateway/backup-gateway-55f78944f6-chbwm: 5 restarts
cert-manager/cert-manager-75944f484-k8x88: 63 restarts
cert-manager/cert-manager-cainjector-74f994b988-shnfp: 75 restarts
cert-manager/cert-manager-webhook-76ccbc5994-whqc8: 4 restarts
cilium-spire/spire-agent-2xj9z: 277 restarts
cilium-spire/spire-agent-bf7g7: 282 restarts
cilium-spire/spire-agent-hpld8: 279 restarts
cilium-spire/spire-agent-hrngt: 20 restarts
cilium-spire/spire-agent-sm9xs: 285 restarts
cilium-spire/spire-agent-xk8cl: 281 restarts
cilium-spire/spire-agent-zqpt4: 288 restarts
cilium-spire/spire-server-0: 8 restarts
cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-wzdfh: 223 restarts
cnpg-system/cnpg-cloudnative-pg-6d8bdc546d-zl8gc: 242 restarts
echo-server/echo-server-7b46895b56-bzhct: 4 restarts
external-secrets/external-secrets-cert-controller-7b5c8c9659-z4lhs: 4 restarts
external-secrets/external-secrets-webhook-57bfc8987-qw62w: 4 restarts
ingress-nginx/ingress-nginx-controller-8445475547-qjwpd: 4 restarts
kube-system/cilium-9t574: 5 restarts
kube-system/cilium-c8kqc: 12 restarts
kube-system/cilium-envoy-brdkr: 10 restarts
kube-system/cilium-envoy-dzx97: 12 restarts
kube-system/cilium-envoy-nwfj5: 5 restarts
kube-system/cilium-envoy-z9854: 7 restarts
kube-system/cilium-g5h5t: 10 restarts
kube-system/cilium-operator-84c4fb58c7-jlhkp: 341 restarts
kube-system/cilium-qw7d6: 7 restarts
kube-system/coredns-589f44dc88-t2hc7: 4 restarts
kube-system/etcd-nlk8s-ctrl01: 6 restarts
kube-system/etcd-nlk8s-ctrl02: 11 restarts
kube-system/etcd-nlk8s-ctrl03: 77 restarts
kube-system/kube-apiserver-nlk8s-ctrl01: 50 restarts
kube-system/kube-apiserver-nlk8s-ctrl02: 18 restarts
kube-system/kube-apiserver-nlk8s-ctrl03: 126 restarts
kube-system/kube-controller-manager-nlk8s-ctrl01: 218 restarts
kube-system/kube-controller-manager-nlk8s-ctrl02: 20 restarts
kube-system/kube-controller-manager-nlk8s-ctrl03: 210 restarts
kube-system/kube-proxy-7jvns: 12 restarts
kube-system/kube-proxy-jvln5: 6 restarts
kube-system/kube-proxy-sg86x: 7 restarts
kube-system/kube-proxy-xhgkv: 5 restarts
kube-system/kube-scheduler-nlk8s-ctrl01: 206 restarts
kube-system/kube-scheduler-nlk8s-ctrl02: 12 restarts
kube-system/kube-scheduler-nlk8s-ctrl03: 218 restarts
kube-system/metrics-server-7f76dc54d5-gvlpm: 5 restarts
kube-system/tetragon-5gk99: 11 restarts
kube-system/tetragon-75hdg: 32 restarts
kube-system/tetragon-878gv: 9 restarts
kube-system/tetragon-jz2b6: 20 restarts
kube-system/tetragon-mdsn9: 44 restarts
kube-system/tetragon-tbcc7: 12 restarts
kube-system/tetragon-vbs6v: 26 restarts
kubernetes-dashboard/kubernetes-dashboard-auth-8f5d95bd5-fxp2n: 4 restarts
kubernetes-dashboard/kubernetes-dashboard-metrics-scraper-7685fd8b77-lvn4g: 4 restarts
kyverno/kyverno-admission-controller-584d7f7684-6k9gg: 297 restarts
kyverno/kyverno-reports-controller-7bbf4b866b-rq8pt: 304 restarts
logging/loki-0: 19 restarts
logging/loki-canary-bbplf: 14 restarts
logging/loki-canary-n69w2: 4 restarts
logging/loki-canary-xbmzr: 8 restarts
logging/loki-canary-zhxrk: 4 restarts
logging/promtail-5jr9j: 7 restarts
logging/promtail-94tkz: 4 restarts
logging/promtail-br4rf: 9 restarts
logging/promtail-hp5sc: 13 restarts
logging/promtail-lphvc: 4 restarts
logging/promtail-m2gzm: 13 restarts
logging/promtail-ng69s: 17 restarts
monitoring/bgpalerter-b7bc9c8c-kdlv5: 33 restarts
monitoring/goldpinger-fjpnh: 12 restarts
monitoring/goldpinger-gb4mq: 21 restarts
monitoring/goldpinger-rb96x: 11 restarts
monitoring/goldpinger-scljk: 6 restarts
monitoring/goldpinger-t8x65: 12 restarts
monitoring/monitoring-grafana-7d6c5795b8-6cvtn: 40 restarts
monitoring/monitoring-grafana-7d6c5795b8-vbrmn: 37 restarts
monitoring/monitoring-kube-prometheus-operator-67d8d4c647-dhmmb: 31 restarts
monitoring/monitoring-kube-state-metrics-75f9fff55b-prwns: 205 restarts
monitoring/monitoring-prometheus-node-exporter-6dl8r: 187 restarts
monitoring/monitoring-prometheus-node-exporter-6sc8j: 23 restarts
monitoring/monitoring-prometheus-node-exporter-88hp8: 13 restarts
monitoring/monitoring-prometheus-node-exporter-8bq88: 9 restarts
monitoring/monitoring-prometheus-node-exporter-vgp6b: 9 restarts
monitoring/monitoring-prometheus-node-exporter-wmcb8: 48 restarts
monitoring/prometheus-monitoring-kube-prometheus-prometheus-0: 5 restarts
monitoring/prometheus-monitoring-kube-prometheus-prometheus-1: 141 restarts
monitoring/thanos-compactor-0: 4 restarts
monitoring/thanos-query-5f9b54bf4-cjxr2: 4 restarts
monitoring/thanos-store-1: 4 restarts
nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-75b84759cfvtflq: 341 restarts
reloader/reloader-reloader-59cd5bfbd4-kndb5: 4 restarts
synology-csi/synology-csi-controller-0: 4 restarts
synology-csi/synology-csi-node-4nxcz: 10 restarts
synology-csi/synology-csi-node-kxrjb: 27 restarts
synology-csi/synology-csi-node-l72f8: 11 restarts
synology-csi/synology-csi-node-mrqzg: 24 restarts
synology-csi/synology-csi-node-ptwb8: 12 restarts
synology-csi/synology-csi-node-sfdmg: 20 restarts
synology-csi/synology-csi-node-zch7n: 47 restarts
velero/node-agent-54dn2: 10 restarts
velero/node-agent-sm5xl: 6 restarts
velero/velero-f7fc5f448-4tcfl: 4 restarts
velero/velero-ui-687565868b-b9xr7: 15534 restarts
well-known/well-known-7b9498f5f5-sf659: 4 restarts

### Recent Warnings (5)
```
kube-system              87s         Warning   Unhealthy         pod/kube-apiserver-nlk8s-ctrl03                                   Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system              86s         Warning   Unhealthy         pod/etcd-nlk8s-ctrl03                                             Readiness probe failed: HTTP probe failed with statuscode: 503
logging                  79s         Warning   Unhealthy         pod/promtail-br4rf                                                      Readiness probe failed: Get "http://10.0.0.144:3101/ready": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
awx                      78s         Warning   FailedKillPod     pod/automation-job-46605-4zd8x                                          error killing pod: failed to "KillContainer" for "worker" with KillContainerError: "rpc error: code = Unknown desc = failed to stop container \"ad577037b1178249534df7baf35d292a3fbf8c76b8865f46c16349787ff970ef\": ttrpc: closed"
kube-system              33s         Warning   Unhealthy         pod/kube-apiserver-nlk8s-ctrl01                                   Readiness probe failed: HTTP probe failed with statuscode: 500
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
- cilium (cilium-1.20.0) in kube-system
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
