# K8s Cluster Snapshot

**Date:** 2025-12-06 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: ⚠️ DEGRADED

| Check | Status |
|-------|--------|
| Unhealthy Pods | 2 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 8 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 8 (3 ctrl, 5 workers) |
| Pods | 111 |
| Services | 61 |
| PVCs | 11 |
| Helm Releases | 11 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 3 |
| External Secrets | 12 |
| Certificates | 1 |

## Nodes
```
NAME                 STATUS   ROLES           AGE     VERSION   INTERNAL-IP       EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION      CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   32d     v1.34.2   10.0.X.X     <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   30d     v1.34.2   10.0.X.X     <none>        Ubuntu 24.04.3 LTS   6.17.2-2-pve        containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   32d     v1.34.2   10.0.X.X     <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-node01    Ready    worker          31d     v1.34.2   10.0.X.X     <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node02    Ready    worker          31d     v1.34.2   10.0.X.X     <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node03    Ready    worker          31d     v1.34.2   10.0.X.X     <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node04    Ready    worker          31d     v1.34.2   10.0.X.X     <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
notrf01k8s-node01    Ready    <none>          9m16s   v1.34.2   198.51.100.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
```

## Unhealthy Pods
```
cilium-spire             spire-agent-8n2ff                                                 0/1   Init:0/1           5 (2m24s ago)    9m16s
velero                   velero-node-agent-fbdfq                                           0/1   CrashLoopBackOff   6 (63s ago)      8m49s
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           10d
argocd                   argocd-redis                                      1/1     1            1           10d
argocd                   argocd-repo-server                                2/2     2            2           10d
argocd                   argocd-server                                     2/2     2            2           10d
awx                      awx-operator-controller-manager                   1/1     1            1           31d
awx                      my-awx-task                                       1/1     1            1           31d
awx                      my-awx-web                                        1/1     1            1           31d
bentopdf                 bentopdf                                          1/1     1            1           6d12h
cert-manager             cert-manager                                      1/1     1            1           5d7h
cert-manager             cert-manager-cainjector                           1/1     1            1           5d7h
cert-manager             cert-manager-webhook                              1/1     1            1           5d7h
external-secrets         external-secrets                                  1/1     1            1           6d7h
external-secrets         external-secrets-cert-controller                  1/1     1            1           6d7h
external-secrets         external-secrets-webhook                          1/1     1            1           6d7h
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           11d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           30d
kube-system              cilium-operator                                   1/1     1            1           7d13h
kube-system              coredns                                           2/2     2            2           32d
kube-system              hubble-relay                                      1/1     1            1           7d13h
kube-system              hubble-ui                                         1/1     1            1           7d13h
kube-system              metrics-server                                    1/1     1            1           31d
kubernetes-dashboard     dashboard-metrics-scraper                         1/1     1            1           30d
kubernetes-dashboard     kubernetes-dashboard                              1/1     1            1           30d
minio                    minio                                             1/1     1            1           11d
monitoring               monitoring-grafana                                2/2     2            2           8d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           30d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           30d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           30d
pihole                   pihole                                            1/1     1            1           6d9h
velero                   velero                                            1/1     1            1           10d
velero                   velero-ui                                         1/1     1            1           10d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     10d
awx            my-awx-postgres-15                                     1/1     31d
cilium-spire   spire-server                                           1/1     7d3h
logging        loki                                                   1/1     5d12h
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     8d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     8d
synology-csi   synology-csi-controller                                1/1     8d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   30d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 7d6h
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                5d1h
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 7d5h
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 7d5h
```

## Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                          ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net     10.0.X.X   80, 443   10d
awx                    awx                    nginx   awx.example.net        10.0.X.X   80        9d
bentopdf               bentopdf               nginx   bentopdf.example.net   10.0.X.X   80        6d12h
kube-system            hubble-ui              nginx   hubble.example.net     10.0.X.X   80, 443   7d12h
kubernetes-dashboard   kubernetes-dashboard   nginx   k8s.example.net        10.0.X.X   80        9d
minio                  minio-console          nginx   minio.example.net      10.0.X.X   80        11d
monitoring             grafana                nginx   grafana.example.net    10.0.X.X   80        9d
pihole                 pihole-ingress         nginx   pihole.example.net     10.0.X.X   80        11d
velero                 velero-ui              nginx   velero.example.net     10.0.X.X   80        10d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 31d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 8d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 7d3h
logging        storage-loki-0                                                                                                   Bound    pvc-ead084c7-26e8-459a-99f8-93ffb62b82e9   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 5d12h
minio          minio-data-csi                                                                                                   Bound    pvc-7ed8ddf6-ff5f-4a09-87b3-add99604e608   1Ti        RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 8d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 8d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 8d
monitoring     monitoring-grafana                                                                                               Bound    pvc-55805781-0f58-4d80-9074-a62cec165932   20Gi       RWO            nfs-client                                <unset>                 8d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 8d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 8d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 11d
```

## Helm Releases
```
NAME            	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd          	argocd                	3       	2025-11-29 02:18:52.98547378 +0000 UTC 	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager    	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium          	kube-system           	8       	2025-12-02 22:13:01.778472201 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets	external-secrets      	1       	2025-11-29 19:53:58.182715236 +0000 UTC	deployed	external-secrets-0.12.1               	v0.12.1    
ingress-nginx   	ingress-nginx         	6       	2025-11-30 20:29:39.171185711 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent       	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
loki            	logging               	2       	2025-12-01 01:16:24.090060483 +0000 UTC	deployed	loki-6.46.0                           	3.5.7      
monitoring      	monitoring            	17      	2025-12-01 21:21:45.662633308 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner 	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail        	logging               	4       	2025-12-01 01:45:36.092885959 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
synology-csi    	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
```

## ArgoCD Applications
```
NAMESPACE   NAME       SYNC STATUS   HEALTH STATUS
argocd      bentopdf   Unknown       Healthy
argocd      pihole     Unknown       Healthy
argocd      velero     Unknown       Progressing
```

## Velero Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE   PAUSED
daily-backup    Enabled   0 2 * * *   60m          10d   
weekly-backup   Enabled   0 3 * * 0   5d23h        10d   
```

## Warning Events (Recent)
```
NAMESPACE      LAST SEEN   TYPE      REASON             OBJECT                                          MESSAGE
kube-system    9m18s       Warning   FailedScheduling   pod/cilium-envoy-77slm                          0/8 nodes are available: 1 node(s) didn't match pod affinity rules, 7 node(s) didn't satisfy plugin(s) [NodeAffinity]. no new claims to deallocate, preemption: 0/8 nodes are available: 8 Preemption is not helpful for scheduling.
kube-system    25m         Warning   Unhealthy          pod/kube-apiserver-nlk8s-ctrl01           Readiness probe failed: HTTP probe failed with statuscode: 500
velero         101s        Warning   BackOff            pod/velero-node-agent-fbdfq                     Back-off restarting failed container node-agent in pod velero-node-agent-fbdfq_velero(d36ab493-1887-4554-a32b-4cba8c39f99d)
synology-csi   88s         Warning   DNSConfigForming   pod/synology-csi-node-w4rrp                     Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
kube-system    79s         Warning   DNSConfigForming   pod/cilium-fvklh                                Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
kube-system    71s         Warning   DNSConfigForming   pod/cilium-envoy-77slm                          Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
cilium-spire   67s         Warning   BackOff            pod/spire-agent-8n2ff                           Back-off restarting failed container init in pod spire-agent-8n2ff_cilium-spire(3f8eefc4-a263-4385-9750-01760a4d1dbf)
monitoring     30s         Warning   DNSConfigForming   pod/monitoring-prometheus-node-exporter-9m8bt   Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
