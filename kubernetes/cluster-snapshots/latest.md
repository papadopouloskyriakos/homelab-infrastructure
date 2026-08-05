# K8s Cluster Snapshot

**Date:** 2026-08-05 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: ⚠️ DEGRADED

| Check | Status |
|-------|--------|
| Unhealthy Pods | 1 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 53 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 192 |
| Services | 84 |
| PVCs | 21 |
| Helm Releases | 14 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 16 |
| Certificates | 21 |

## Nodes
```
NAME                 STATUS   ROLES           AGE    VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION      CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   274d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.0-23-generic   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   272d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.2-2-pve        containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   274d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.0-19-generic   containerd://2.1.5
nlk8s-node01    Ready    worker          273d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-134-generic   containerd://2.1.5
nlk8s-node02    Ready    worker          273d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-106-generic   containerd://2.1.5
nlk8s-node03    Ready    worker          273d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-101-generic   containerd://2.1.5
nlk8s-node04    Ready    worker          273d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-101-generic   containerd://2.1.5
```

## Unhealthy Pods
```
ingress-nginx            ingress-nginx-controller-8445475547-cz8k2                         0/1   OOMKilled   0                  28d
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           252d
argocd                   argocd-notifications-controller                   1/1     1            1           143d
argocd                   argocd-redis                                      1/1     1            1           252d
argocd                   argocd-repo-server                                2/2     2            2           252d
argocd                   argocd-server                                     2/2     2            2           252d
awx                      awx-operator-controller-manager                   1/1     1            1           273d
awx                      my-awx-task                                       1/1     1            1           273d
awx                      my-awx-web                                        1/1     1            1           273d
bentopdf                 bentopdf                                          1/1     1            1           248d
cert-manager             cert-manager                                      1/1     1            1           247d
cert-manager             cert-manager-cainjector                           1/1     1            1           247d
cert-manager             cert-manager-webhook                              1/1     1            1           247d
echo-server              echo-server                                       1/1     1            1           142d
external-secrets         external-secrets                                  1/1     1            1           248d
external-secrets         external-secrets-cert-controller                  1/1     1            1           248d
external-secrets         external-secrets-webhook                          1/1     1            1           248d
gatus                    gatus                                             1/1     1            1           231d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           253d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           272d
kube-system              cilium-operator                                   1/1     1            1           249d
kube-system              clustermesh-apiserver                             1/1     1            1           241d
kube-system              coredns                                           2/2     2            2           274d
kube-system              hubble-relay                                      1/1     1            1           249d
kube-system              hubble-ui                                         1/1     1            1           249d
kube-system              metrics-server                                    1/1     1            1           273d
kube-system              tetragon-operator                                 1/1     1            1           228d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           235d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           235d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           235d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           235d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           235d
monitoring               bgpalerter                                        1/1     1            1           233d
monitoring               monitoring-grafana                                2/2     2            2           115d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           115d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           115d
monitoring               snmp-exporter                                     1/1     1            1           235d
monitoring               thanos-query                                      2/2     2            2           236d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           272d
pihole                   pihole                                            1/1     1            1           248d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           236d
velero                   velero                                            1/1     1            1           252d
velero                   velero-ui                                         1/1     1            1           252d
well-known               well-known                                        1/1     1            1           230d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     252d
awx            my-awx-postgres-15                                     1/1     273d
cilium-spire   spire-server                                           1/1     249d
logging        loki                                                   1/1     228d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     115d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     115d
monitoring     thanos-compactor                                       1/1     236d
monitoring     thanos-store                                           2/2     236d
seaweedfs      seaweedfs-filer                                        2/2     237d
seaweedfs      seaweedfs-master                                       3/3     237d
seaweedfs      seaweedfs-volume                                       2/2     5d11h
synology-csi   synology-csi-controller                                1/1     250d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   272d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               241d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 249d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                247d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 249d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 249d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   252d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        251d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        248d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        142d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   231d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        236d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        235d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        240d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        251d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        235d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        236d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        253d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        237d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        237d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        252d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   230d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 273d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 250d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 249d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 231d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 228d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 250d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 250d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 236d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 236d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 236d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 115d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 250d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 250d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 253d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 237d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 237d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 237d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 237d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 237d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 237d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 237d
```

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	9       	2026-03-15 17:16:45.748376325 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	21      	2026-07-07 13:27:42.463449823 +0000 UTC	deployed	cilium-1.19.5                         	1.19.5     
external-secrets    	external-secrets      	2       	2025-12-16 13:20:23.175188029 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	14      	2026-07-07 14:07:26.472035985 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	7       	2026-07-07 14:02:10.666450172 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	12      	2026-07-07 13:12:39.944244427 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
monitoring          	monitoring            	22      	2026-08-03 20:44:40.513485353 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	15      	2026-08-01 04:01:07.781707084 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

## ArgoCD Applications
```
NAMESPACE   NAME          SYNC STATUS   HEALTH STATUS
argocd      bentopdf      Synced        Healthy
argocd      echo-server   Synced        Healthy
argocd      pihole        Synced        Healthy
argocd      velero        Synced        Healthy
```

## Velero Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          252d   false
weekly-backup   Enabled   0 3 * * 0   3d           252d   false
```

## Warning Events (Recent)
```
NAMESPACE                LAST SEEN   TYPE      REASON      OBJECT                                                                MESSAGE
argocd                   49m         Warning   Unhealthy   pod/argocd-server-64dd47d8bf-fkr26                                    Readiness probe failed: Get "https://10.0.3.114:8080/healthz": context deadline exceeded
monitoring               49m         Warning   Unhealthy   pod/monitoring-kube-prometheus-operator-67d8d4c647-5955s              Liveness probe failed: Get "https://10.0.3.94:10250/healthz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system              49m         Warning   Unhealthy   pod/hubble-relay-7bc7f44865-glwjd                                     Liveness probe failed: timeout: health rpc did not complete within 10s
cilium-spire             49m         Warning   Unhealthy   pod/spire-agent-49g4h                                                 Liveness probe failed: Get "http://10.0.X.X:4251/live": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring               49m         Warning   Unhealthy   pod/monitoring-kube-prometheus-operator-67d8d4c647-5955s              Readiness probe failed: Get "https://10.0.3.94:10250/healthz": context deadline exceeded
monitoring               49m         Warning   Unhealthy   pod/monitoring-prometheus-node-exporter-wmcb8                         Liveness probe failed: Get "http://10.0.X.X:9100/": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring               49m         Warning   Unhealthy   pod/monitoring-kube-prometheus-operator-67d8d4c647-5955s              Liveness probe failed: Get "https://10.0.3.94:10250/healthz": context deadline exceeded
argocd                   48m         Warning   Unhealthy   pod/argocd-server-64dd47d8bf-fkr26                                    Liveness probe failed: Get "http://10.0.3.114:8080/healthz?full=true": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
seaweedfs                48m         Warning   Unhealthy   pod/seaweedfs-master-2                                                Liveness probe failed: Get "http://10.0.3.152:9333/cluster/status": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
seaweedfs                48m         Warning   Unhealthy   pod/seaweedfs-filer-1                                                 Liveness probe failed: Get "http://10.0.3.38:8888/": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
seaweedfs                48m         Warning   Unhealthy   pod/seaweedfs-volume-1                                                Readiness probe failed: Get "http://10.0.3.166:8080/healthz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system              48m         Warning   Unhealthy   pod/hubble-ui-6bb97d8894-nnkx5                                        Liveness probe failed: Get "http://10.0.3.69:8081/healthz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
kube-system              48m         Warning   Unhealthy   pod/cilium-8prx7                                                      Liveness probe failed: Get "http://127.0.0.1:9879/healthz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring               48m         Warning   Unhealthy   pod/prometheus-monitoring-kube-prometheus-prometheus-0                Liveness probe failed: Get "http://10.0.3.203:9090/-/healthy": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
