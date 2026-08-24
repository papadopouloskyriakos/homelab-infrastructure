# K8s Cluster Snapshot

**Date:** 2026-08-24 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 35 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 63 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.36.3 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 192 |
| Services | 91 |
| PVCs | 23 |
| Helm Releases | 15 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 20 |
| Certificates | 21 |

## Nodes
```
NAME                 STATUS   ROLES           AGE    VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION             CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   293d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   291d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.14-12-pve (amd64)      containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   293d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node01    Ready    worker          292d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node02    Ready    worker          292d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node03    Ready    worker          292d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node04    Ready    worker          292d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
```

## Unhealthy Pods
```
default                  fence-probe                                                       0/1   Error              0                 4h47m
logging                  loki-0                                                            1/2   CrashLoopBackOff   22 (91s ago)      7d10h
monitoring               bgpalerter-789f984488-b2fpj                                       0/1   Pending            0                 3h36m
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                2/3   CrashLoopBackOff   92 (2m43s ago)    6d4h
monitoring               thanos-compactor-0                                                0/1   CrashLoopBackOff   38 (2m49s ago)    3d17h
seaweedfs                seaweedfs-read-canary-29792183-4ccsh                              0/1   Error              0                 157m
seaweedfs                seaweedfs-read-canary-29792183-6vxxw                              0/1   Error              0                 157m
velero                   argocd-default-kopia-maintain-job-1787514854153-66z9r             0/1   Error              0                 7h6m
velero                   argocd-default-kopia-maintain-job-1787515627611-gfzr9             0/1   Error              0                 6h53m
velero                   argocd-default-kopia-maintain-job-1787516396098-kfvr6             0/1   Error              0                 6h40m
velero                   awx-default-kopia-maintain-job-1787537477433-rv7vs                0/1   Error              0                 49m
velero                   awx-default-kopia-maintain-job-1787537785465-d5sjn                0/1   Error              0                 44m
velero                   awx-default-kopia-maintain-job-1787538077435-qxh8v                0/1   Error              0                 39m
velero                   cilium-spire-default-kopia-maintain-job-1787515004231-l44tg       0/1   Error              0                 7h4m
velero                   cilium-spire-default-kopia-maintain-job-1787515777659-xwvst       0/1   Error              0                 6h51m
velero                   cilium-spire-default-kopia-maintain-job-1787516547163-8fwlz       0/1   Error              0                 6h38m
velero                   gatus-default-kopia-maintain-job-1787514699898-pglfv              0/1   Error              0                 7h9m
velero                   gatus-default-kopia-maintain-job-1787515473456-vw8hr              0/1   Error              0                 6h56m
velero                   gatus-default-kopia-maintain-job-1787516238890-tsm8n              0/1   Error              0                 6h43m
velero                   kubernetes-dashboard-default-kopia-maintain-job-17875147046nf6r   0/1   Error              0                 7h9m
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787515478zh6jd   0/1   Error              0                 6h56m
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787516245rj97k   0/1   Error              0                 6h43m
velero                   logging-default-kopia-maintain-job-1787515010277-kjjpk            0/1   Error              0                 7h3m
velero                   logging-default-kopia-maintain-job-1787515787734-nncqk            0/1   Error              0                 6h51m
velero                   logging-default-kopia-maintain-job-1787516552197-fbjtl            0/1   Error              0                 6h38m
velero                   monitoring-default-kopia-maintain-job-1787537485542-pftlg         0/1   Error              0                 49m
velero                   monitoring-default-kopia-maintain-job-1787537795509-cr2zg         0/1   Error              0                 44m
velero                   monitoring-default-kopia-maintain-job-1787539075485-nr7nj         0/1   Error              0                 22m
velero                   pihole-default-kopia-maintain-job-1787537205849-vzxbx             0/1   Error              0                 54m
velero                   pihole-default-kopia-maintain-job-1787537494574-v6pq7             0/1   Error              0                 49m
velero                   pihole-default-kopia-maintain-job-1787537777435-5x6kn             0/1   Error              0                 44m
velero                   well-known-default-kopia-maintain-job-1787514401817-t764g         0/1   Error              0                 7h14m
velero                   well-known-default-kopia-maintain-job-1787515168357-6hg2p         0/1   Error              0                 7h1m
velero                   well-known-default-kopia-maintain-job-1787515941813-z8k5h         0/1   Error              0                 6h48m
velero                   well-known-default-kopia-maintain-job-1787516706278-fndcj         0/1   Error              0                 6h35m
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           271d
argocd                   argocd-notifications-controller                   1/1     1            1           162d
argocd                   argocd-redis                                      1/1     1            1           271d
argocd                   argocd-repo-server                                2/2     2            2           271d
argocd                   argocd-server                                     2/2     2            2           271d
awx                      awx-operator-controller-manager                   1/1     1            1           292d
awx                      my-awx-task                                       1/1     1            1           292d
awx                      my-awx-web                                        1/1     1            1           292d
bentopdf                 bentopdf                                          1/1     1            1           267d
cert-manager             cert-manager                                      1/1     1            1           266d
cert-manager             cert-manager-cainjector                           1/1     1            1           266d
cert-manager             cert-manager-webhook                              1/1     1            1           266d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           8h
echo-server              echo-server                                       1/1     1            1           161d
external-secrets         external-secrets                                  1/1     1            1           267d
external-secrets         external-secrets-cert-controller                  1/1     1            1           267d
external-secrets         external-secrets-webhook                          1/1     1            1           267d
gatus                    gatus                                             1/1     1            1           250d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           272d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           291d
kube-system              cilium-operator                                   1/1     1            1           268d
kube-system              clustermesh-apiserver                             1/1     1            1           260d
kube-system              coredns                                           2/2     2            2           293d
kube-system              hubble-relay                                      1/1     1            1           268d
kube-system              hubble-ui                                         1/1     1            1           268d
kube-system              metrics-server                                    1/1     1            1           292d
kube-system              tetragon-operator                                 1/1     1            1           247d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           254d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           254d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           254d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           254d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           254d
monitoring               bgpalerter                                        0/1     1            0           252d
monitoring               monitoring-grafana                                2/2     2            2           134d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           134d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           134d
monitoring               snmp-exporter                                     1/1     1            1           254d
monitoring               thanos-query                                      2/2     2            2           255d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           291d
pihole                   pihole                                            1/1     1            1           267d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           255d
velero                   velero                                            1/1     1            1           271d
velero                   velero-ui                                         1/1     1            1           271d
well-known               well-known                                        1/1     1            1           249d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     271d
awx            my-awx-postgres-15                                     1/1     292d
cilium-spire   spire-server                                           1/1     268d
logging        loki                                                   0/1     247d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     134d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       1/2     134d
monitoring     thanos-compactor                                       0/1     255d
monitoring     thanos-store                                           2/2     255d
seaweedfs      seaweedfs-filer                                        2/2     256d
seaweedfs      seaweedfs-master                                       3/3     256d
seaweedfs      seaweedfs-volume                                       2/2     24d
synology-csi   synology-csi-controller                                1/1     269d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   291d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               260d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 268d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                266d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 268d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 268d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   271d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        270d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        267d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        161d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   250d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        255d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        254d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        259d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        270d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        254d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        255d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        272d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        256d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        256d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        271d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   249d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 292d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 269d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 268d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 250d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 247d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 269d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 269d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 255d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 255d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 255d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 134d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 269d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 269d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 272d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 256d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 256d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 256d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 256d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 256d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 256d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 256d
seaweedfs      seaweedfs-filer-meta-1                                                                                           Bound    pvc-6a80e199-47f0-40a6-a6e0-56d42ec06fc1   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 6h44m
seaweedfs      seaweedfs-filer-meta-2                                                                                           Bound    pvc-2b2bd706-89a6-4a50-a197-29c1f5f8c22d   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 4h57m
```

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	10      	2026-08-22 21:03:45.885765007 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	4       	2026-08-16 20:22:17.02474649 +0000 UTC 	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	23      	2026-08-16 19:52:42.423404071 +0000 UTC	deployed	cilium-1.20.0                         	1.20.0     
cnpg                	cnpg-system           	1       	2026-08-23 18:35:22.841169369 +0000 UTC	deployed	cloudnative-pg-0.29.0                 	1.30.0     
external-secrets    	external-secrets      	3       	2026-08-16 19:44:17.756739716 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	14      	2026-07-07 14:07:26.472035985 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	8       	2026-08-16 19:44:19.392287363 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	12      	2026-07-07 13:12:39.944244427 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
monitoring          	monitoring            	31      	2026-08-23 20:16:45.769249202 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	17      	2026-08-23 22:17:02.237225062 +0000 UTC	deployed	seaweedfs-4.44.0                      	4.44       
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
daily-backup    Enabled   0 2 * * *   60m          271d   false
weekly-backup   Enabled   0 3 * * 0   24h          271d   false
```

## Warning Events (Recent)
```
NAMESPACE       LAST SEEN   TYPE      REASON                 OBJECT                                                    MESSAGE
monitoring      33m         Warning   FailedScheduling       pod/bgpalerter-789f984488-b2fpj                           0/7 nodes are available: 3 node(s) had untolerated taint(s), 4 Insufficient memory. no new claims to deallocate, preemption: 0/7 nodes are available: 3 Preemption is not helpful for scheduling, 4 No preemption victims found for incoming pod.
velero          118m        Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1787532077599          Job has reached the specified backoff limit
logging         117m        Warning   Unhealthy              pod/promtail-m2gzm                                        Readiness probe failed: Get "http://10.0.5.169:3101/ready": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring      117m        Warning   Unhealthy              pod/goldpinger-rb96x                                      Liveness probe failed: Get "http://10.0.5.34:8080/healthz": dial tcp 10.0.5.34:8080: connect: connection refused
monitoring      117m        Warning   Unhealthy              pod/goldpinger-rb96x                                      Readiness probe failed: Get "http://10.0.5.34:8080/healthz": dial tcp 10.0.5.34:8080: connect: connection refused
argocd          114m        Warning   Unhealthy              pod/argocd-repo-server-7dfc645f84-v5pqx                   Liveness probe failed: Get "http://10.0.6.237:8084/healthz?full=true": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
seaweedfs       103m        Warning   Unhealthy              pod/seaweedfs-filer-meta-1                                Liveness probe failed: Get "https://10.0.2.127:8000/healthz": context deadline exceeded
seaweedfs       102m        Warning   Unhealthy              pod/seaweedfs-filer-meta-1                                Liveness probe failed: Get "https://10.0.2.127:8000/healthz": net/http: request canceled (Client.Timeout exceeded while awaiting headers)
monitoring      99m         Warning   Unhealthy              pod/prometheus-monitoring-kube-prometheus-prometheus-1    Readiness probe failed: Get "http://10.0.2.253:9090/-/ready": dial tcp 10.0.2.253:9090: connect: connection refused
kube-system     91m         Warning   Unhealthy              pod/etcd-nlk8s-ctrl02                               Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
seaweedfs       89m         Warning   Unhealthy              pod/seaweedfs-filer-0                                     Liveness probe failed: Get "http://10.0.3.32:8888/": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring      87m         Warning   Unhealthy              pod/monitoring-prometheus-node-exporter-88hp8             Readiness probe failed: Get "http://10.0.X.X:9100/": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring      87m         Warning   Unhealthy              pod/goldpinger-rb96x                                      Liveness probe failed: Get "http://10.0.5.34:8080/healthz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
monitoring      87m         Warning   Unhealthy              pod/goldpinger-rb96x                                      Readiness probe failed: Get "http://10.0.5.34:8080/healthz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
