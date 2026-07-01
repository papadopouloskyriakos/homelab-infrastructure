# K8s Cluster Context (Lite)
<!-- 
LLM: Compact cluster snapshot for quick analysis. Use cluster-context-full.md for deep troubleshooting.
-->

**Generated:** 2026-07-01 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **v3.1.0**

## Health: HEALTHY ✅

| Check | Value |
|-------|-------|
| Unhealthy Pods | 0 |
| Pending PVCs | 0 |
| Total Restarts | 3031 |

## Topology

- **K8s:** v1.34.2 | **CNI:** Cilium 1.18.4
- **Nodes:** 7 (3 control-plane, 4 workers)
- **Pods:** 151

### Nodes
- **nlk8s-ctrl01** (control-plane) 10.0.X.X | CPU:4 Mem:8005928Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl02** (control-plane) 10.0.X.X | CPU:4 Mem:8092Mi | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-ctrl03** (control-plane) 10.0.X.X | CPU:4 Mem:8006944Ki | Taints:node-role.kubernetes.io/control-plane=:NoSchedule
- **nlk8s-node01** (worker) 10.0.X.X | CPU:8 Mem:8005716Ki | Taints:none
- **nlk8s-node02** (worker) 10.0.X.X | CPU:8 Mem:8006756Ki | Taints:none
- **nlk8s-node03** (worker) 10.0.X.X | CPU:8 Mem:8006732Ki | Taints:none
- **nlk8s-node04** (worker) 10.0.X.X | CPU:8 Mem:8006740Ki | Taints:none

## Anomalies

### Unhealthy Pods
_None_

### High Restart Pods (>3)
argocd/argocd-server-64dd47d8bf-mcx86: 28 restarts
awx/awx-operator-controller-manager-f84fc744-czzgj: 39 restarts
cert-manager/cert-manager-75944f484-htnps: 9 restarts
cilium-spire/spire-agent-26mm7: 12 restarts
cilium-spire/spire-agent-9whrn: 5 restarts
cilium-spire/spire-agent-jn2zt: 5 restarts
cilium-spire/spire-agent-lvrj5: 7 restarts
cilium-spire/spire-agent-xwbn2: 9 restarts
gitlab-agent-k8s-agent/k8s-agent-gitlab-agent-v2-5497c74f89-5ntt6: 20 restarts
kube-system/cilium-22zgh: 9 restarts
kube-system/cilium-envoy-cfv8x: 7 restarts
kube-system/cilium-envoy-mmfnj: 9 restarts
kube-system/cilium-gz5mp: 7 restarts
kube-system/cilium-operator-6b94496fcd-qwll4: 43 restarts
kube-system/clustermesh-apiserver-55b4c7cf6d-ltjjr: 28 restarts
kube-system/etcd-nlk8s-ctrl01: 64 restarts
kube-system/hubble-relay-8577574994-88mcm: 7 restarts
kube-system/kube-apiserver-nlk8s-ctrl01: 1991 restarts
kube-system/kube-apiserver-nlk8s-ctrl02: 58 restarts
kube-system/kube-apiserver-nlk8s-ctrl03: 14 restarts
kube-system/kube-controller-manager-nlk8s-ctrl01: 103 restarts
kube-system/kube-controller-manager-nlk8s-ctrl02: 34 restarts
kube-system/kube-controller-manager-nlk8s-ctrl03: 88 restarts
kube-system/kube-scheduler-nlk8s-ctrl01: 36 restarts
kube-system/kube-scheduler-nlk8s-ctrl02: 32 restarts
kube-system/kube-scheduler-nlk8s-ctrl03: 34 restarts
kube-system/tetragon-75hdg: 4 restarts
kube-system/tetragon-878gv: 4 restarts
kube-system/tetragon-mdsn9: 18 restarts
kube-system/tetragon-tbcc7: 4 restarts
kube-system/tetragon-vbs6v: 14 restarts
kubernetes-dashboard/kubernetes-dashboard-kong-5c7f96dd9b-p5nq5: 32 restarts
logging/loki-0: 75 restarts
logging/loki-canary-7shdd: 5 restarts
logging/promtail-hp5sc: 7 restarts
monitoring/bgpalerter-596d7b756b-kngvb: 17 restarts
monitoring/goldpinger-4fvxd: 10 restarts
monitoring/goldpinger-b44g9: 6 restarts
monitoring/goldpinger-cjzc4: 5 restarts
monitoring/goldpinger-f72lw: 57 restarts
monitoring/goldpinger-qs5xt: 14 restarts
monitoring/goldpinger-vtfpx: 10 restarts
monitoring/monitoring-prometheus-node-exporter-6dl8r: 38 restarts
monitoring/monitoring-prometheus-node-exporter-wmcb8: 6 restarts
monitoring/thanos-compactor-0: 8 restarts
nfs-provisioner/nfs-provisioner-nfs-subdir-external-provisioner-84888b495697mkm: 17 restarts
synology-csi/synology-csi-node-577mq: 8 restarts
synology-csi/synology-csi-node-kxrjb: 14 restarts
synology-csi/synology-csi-node-l72f8: 4 restarts
synology-csi/synology-csi-node-ptwb8: 4 restarts
synology-csi/synology-csi-node-zch7n: 18 restarts

### Recent Warnings (5)
```
nfs-provisioner          15m         Warning   BackOff        pod/nfs-provisioner-nfs-subdir-external-provisioner-84888b495697mkm   Back-off restarting failed container nfs-subdir-external-provisioner in pod nfs-provisioner-nfs-subdir-external-provisioner-84888b495697mkm_nfs-provisioner(aa3b3e0e-0140-4d45-92fe-42bcf6d325e9)
logging                  15m         Warning   Unhealthy      pod/promtail-ng69s                                                    Readiness probe failed: Get "http://10.0.2.77:3101/ready": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
cilium-spire             15m         Warning   Unhealthy      pod/spire-agent-26mm7                                                 Readiness probe failed: Get "http://10.0.X.X:4251/ready": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system              15m         Warning   Unhealthy      pod/hubble-relay-8577574994-88mcm                                     Liveness probe failed: timeout: failed to connect service "10.0.2.249:4222" within 10s: context deadline exceeded
awx                      15m         Warning   BackOff        pod/awx-operator-controller-manager-f84fc744-czzgj                    Back-off restarting failed container awx-manager in pod awx-operator-controller-manager-f84fc744-czzgj_awx(ddd1ab43-8f89-4686-83ca-8d612d2c6ad5)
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
