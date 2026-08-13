# K8s Cluster Snapshot

**Date:** 2026-08-13 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 18 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 15 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 191 |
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
nlk8s-ctrl01   Ready    control-plane   282d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.0-23-generic   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   280d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.2-2-pve        containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   282d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   7.0.0-28-generic    containerd://2.1.5
nlk8s-node01    Ready    worker          281d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-134-generic   containerd://2.1.5
nlk8s-node02    Ready    worker          281d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-136-generic   containerd://2.1.5
nlk8s-node03    Ready    worker          281d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-136-generic   containerd://2.1.5
nlk8s-node04    Ready    worker          281d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-136-generic   containerd://2.1.5
```

## Unhealthy Pods
```
velero                   monitoring-default-kopia-maintain-job-1786589139368-df8kh         0/1   Error               0                 15m
velero                   monitoring-default-kopia-maintain-job-1786589439363-9p2lm         0/1   Error               0                 10m
velero                   monitoring-default-kopia-maintain-job-1786589739225-t8sh2         0/1   Error               0                 5m1s
velero                   nfs-provisioner-default-kopia-maintain-job-1786040876571-6bjxq    0/1   Error               0                 6d8h
velero                   nfs-provisioner-default-kopia-maintain-job-1786041167440-x8kbw    0/1   Error               0                 6d8h
velero                   nfs-provisioner-default-kopia-maintain-job-1786041455209-5bhtz    0/1   Error               0                 6d8h
velero                   pihole-default-kopia-maintain-job-1786040852187-99d5q             0/1   Error               0                 6d8h
velero                   pihole-default-kopia-maintain-job-1786041143027-7bfsl             0/1   Error               0                 6d8h
velero                   pihole-default-kopia-maintain-job-1786041487800-cm7xb             0/1   Error               0                 6d8h
velero                   seaweedfs-default-kopia-maintain-job-1786040856243-5mlk6          0/1   Error               0                 6d8h
velero                   seaweedfs-default-kopia-maintain-job-1786041147068-szc9f          0/1   Error               0                 6d8h
velero                   seaweedfs-default-kopia-maintain-job-1786041434895-5md9m          0/1   Error               0                 6d8h
velero                   synology-csi-default-kopia-maintain-job-1786590039224-gwq5g       0/1   ContainerCreating   0                 1s
velero                   velero-resttest-default-kopia-maintain-job-1786040860311-rq69r    0/1   Error               0                 6d8h
velero                   velero-resttest-default-kopia-maintain-job-1786041151140-k7b4s    0/1   Error               0                 6d8h
velero                   velero-resttest-default-kopia-maintain-job-1786041438983-fdkgv    0/1   Error               0                 6d8h
velero                   velero-rt-default-kopia-maintain-job-1786040864370-kv498          0/1   Error               0                 6d8h
velero                   velero-rt-default-kopia-maintain-job-1786041155220-whvtw          0/1   Error               0                 6d8h
velero                   velero-rt-default-kopia-maintain-job-1786041443052-pvhfv          0/1   Error               0                 6d8h
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           260d
argocd                   argocd-notifications-controller                   1/1     1            1           151d
argocd                   argocd-redis                                      1/1     1            1           260d
argocd                   argocd-repo-server                                2/2     2            2           260d
argocd                   argocd-server                                     2/2     2            2           260d
awx                      awx-operator-controller-manager                   1/1     1            1           281d
awx                      my-awx-task                                       1/1     1            1           281d
awx                      my-awx-web                                        1/1     1            1           281d
bentopdf                 bentopdf                                          1/1     1            1           256d
cert-manager             cert-manager                                      1/1     1            1           255d
cert-manager             cert-manager-cainjector                           1/1     1            1           255d
cert-manager             cert-manager-webhook                              1/1     1            1           255d
echo-server              echo-server                                       1/1     1            1           150d
external-secrets         external-secrets                                  1/1     1            1           256d
external-secrets         external-secrets-cert-controller                  1/1     1            1           256d
external-secrets         external-secrets-webhook                          1/1     1            1           256d
gatus                    gatus                                             1/1     1            1           239d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           261d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           280d
kube-system              cilium-operator                                   1/1     1            1           257d
kube-system              clustermesh-apiserver                             1/1     1            1           249d
kube-system              coredns                                           2/2     2            2           282d
kube-system              hubble-relay                                      1/1     1            1           257d
kube-system              hubble-ui                                         1/1     1            1           257d
kube-system              metrics-server                                    1/1     1            1           281d
kube-system              tetragon-operator                                 1/1     1            1           236d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           243d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           243d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           243d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           243d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           243d
monitoring               bgpalerter                                        1/1     1            1           241d
monitoring               monitoring-grafana                                2/2     2            2           123d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           123d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           123d
monitoring               snmp-exporter                                     1/1     1            1           243d
monitoring               thanos-query                                      2/2     2            2           244d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           280d
pihole                   pihole                                            1/1     1            1           256d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           244d
velero                   velero                                            1/1     1            1           260d
velero                   velero-ui                                         1/1     1            1           260d
well-known               well-known                                        1/1     1            1           238d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     260d
awx            my-awx-postgres-15                                     1/1     281d
cilium-spire   spire-server                                           1/1     257d
logging        loki                                                   1/1     236d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     123d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     123d
monitoring     thanos-compactor                                       1/1     244d
monitoring     thanos-store                                           2/2     244d
seaweedfs      seaweedfs-filer                                        2/2     245d
seaweedfs      seaweedfs-master                                       3/3     245d
seaweedfs      seaweedfs-volume                                       2/2     13d
synology-csi   synology-csi-controller                                1/1     258d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   280d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               249d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 257d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                255d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 257d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 257d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   260d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        259d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        256d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        150d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   239d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        244d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        243d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        248d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        259d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        243d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        244d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        261d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        245d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        245d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        260d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   238d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 281d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 258d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 257d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 239d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 236d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 258d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 258d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 244d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 244d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 244d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 123d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 258d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 258d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 261d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 245d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 245d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 245d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 245d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 245d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 245d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 245d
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
monitoring          	monitoring            	25      	2026-08-08 11:43:47.608387062 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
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
daily-backup    Enabled   0 2 * * *   60m          260d   false
weekly-backup   Enabled   0 3 * * 0   4d           260d   false
```

## Warning Events (Recent)
```
NAMESPACE     LAST SEEN   TYPE      REASON                 OBJECT                                                    MESSAGE
kube-system   60m         Warning   Unhealthy              pod/kube-apiserver-nlk8s-ctrl01                     Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system   60m         Warning   Unhealthy              pod/kube-apiserver-nlk8s-ctrl01                     Readiness probe failed: HTTP probe failed with statuscode: 500
velero        60m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786586439623   Job has reached the specified backoff limit
velero        55m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786586739219   Job has reached the specified backoff limit
velero        50m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786587039218   Job has reached the specified backoff limit
velero        44m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786587361420   Job has reached the specified backoff limit
argocd        43m         Warning   Unhealthy              pod/argocd-repo-server-7dfc645f84-q6mbm                   Liveness probe failed: Get "http://10.0.6.93:8084/healthz?full=true": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
velero        40m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786587639251   Job has reached the specified backoff limit
velero        35m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786587939220   Job has reached the specified backoff limit
velero        30m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786588239220   Job has reached the specified backoff limit
velero        25m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786588539222   Job has reached the specified backoff limit
velero        20m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786588839222   Job has reached the specified backoff limit
velero        14m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786589139368   Job has reached the specified backoff limit
velero        9m58s       Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1786589439363   Job has reached the specified backoff limit
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
