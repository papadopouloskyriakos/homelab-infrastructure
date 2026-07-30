# K8s Cluster Snapshot

**Date:** 2026-07-30 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 42 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 312 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 193 |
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
nlk8s-ctrl01   Ready    control-plane   268d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.0-23-generic   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   266d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.2-2-pve        containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   268d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.0-19-generic   containerd://2.1.5
nlk8s-node01    Ready    worker          267d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-134-generic   containerd://2.1.5
nlk8s-node02    Ready    worker          267d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-106-generic   containerd://2.1.5
nlk8s-node03    Ready    worker          267d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-101-generic   containerd://2.1.5
nlk8s-node04    Ready    worker          267d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-101-generic   containerd://2.1.5
```

## Unhealthy Pods
```
velero                   argocd-default-kopia-maintain-job-1785379356263-54qfg             0/1   Error       0                  18m
velero                   argocd-default-kopia-maintain-job-1785379647500-kpk2r             0/1   Error       0                  13m
velero                   argocd-default-kopia-maintain-job-1785380138142-d285g             0/1   Error       0                  5m9s
velero                   awx-default-kopia-maintain-job-1785379374367-drrlp                0/1   Error       0                  17m
velero                   awx-default-kopia-maintain-job-1785379672675-mv87n                0/1   Error       0                  12m
velero                   awx-default-kopia-maintain-job-1785380159225-6gtgr                0/1   Error       0                  4m48s
velero                   cilium-spire-default-kopia-maintain-job-1785379814546-ftzpz       0/1   Error       0                  10m
velero                   cilium-spire-default-kopia-maintain-job-1785380027586-j29ch       0/1   Error       0                  7m
velero                   cilium-spire-default-kopia-maintain-job-1785380287973-gf8hz       0/1   Error       0                  2m39s
velero                   gatus-default-kopia-maintain-job-1785379564956-lttm2              0/1   Error       0                  14m
velero                   gatus-default-kopia-maintain-job-1785380041763-k98kc              0/1   Error       0                  6m46s
velero                   gatus-default-kopia-maintain-job-1785380298089-m6wp7              0/1   Error       0                  2m29s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1785379701k2b57   0/1   Error       0                  12m
velero                   kubernetes-dashboard-default-kopia-maintain-job-1785379864wqw94   0/1   Error       0                  9m43s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1785380179hlnn7   0/1   Error       0                  4m28s
velero                   logging-default-kopia-maintain-job-1785379725858-7rwbc            0/1   Error       0                  12m
velero                   logging-default-kopia-maintain-job-1785379889029-zccz8            0/1   Error       0                  9m18s
velero                   logging-default-kopia-maintain-job-1785380198448-96vss            0/1   Error       0                  4m9s
velero                   monitoring-default-kopia-maintain-job-1785379747999-gd2tm         0/1   Error       0                  11m
velero                   monitoring-default-kopia-maintain-job-1785379913100-nt9db         0/1   Error       0                  8m54s
velero                   monitoring-default-kopia-maintain-job-1785380218511-wddwq         0/1   Error       0                  3m49s
velero                   nfs-provisioner-default-kopia-maintain-job-1785379577053-lqcxx    0/1   Error       0                  14m
velero                   nfs-provisioner-default-kopia-maintain-job-1785380054854-jsnj6    0/1   Error       0                  6m33s
velero                   nfs-provisioner-default-kopia-maintain-job-1785380308206-cbmr7    0/1   Error       0                  2m19s
velero                   pihole-default-kopia-maintain-job-1785379759136-mzqsj             0/1   Error       0                  11m
velero                   pihole-default-kopia-maintain-job-1785379941168-glrh6             0/1   Error       0                  8m26s
velero                   pihole-default-kopia-maintain-job-1785380229575-swdgp             0/1   Error       0                  3m38s
velero                   seaweedfs-default-kopia-maintain-job-1785379768296-zwqzb          0/1   Error       0                  11m
velero                   seaweedfs-default-kopia-maintain-job-1785379961254-xbtw5          0/1   Error       0                  8m6s
velero                   seaweedfs-default-kopia-maintain-job-1785380239667-dxxfc          0/1   Error       0                  3m28s
velero                   synology-csi-default-kopia-maintain-job-1785379587164-pjpjj       0/1   Error       0                  14m
velero                   synology-csi-default-kopia-maintain-job-1785380076931-p6jjl       0/1   Error       0                  6m11s
velero                   synology-csi-default-kopia-maintain-job-1785380326288-xj87h       0/1   Error       0                  2m1s
velero                   velero-resttest-default-kopia-maintain-job-1785379789440-76b57    0/1   Error       0                  10m
velero                   velero-resttest-default-kopia-maintain-job-1785379991369-kkqd4    0/1   Error       0                  7m36s
velero                   velero-resttest-default-kopia-maintain-job-1785380259796-th4dx    0/1   Error       0                  3m8s
velero                   velero-rt-default-kopia-maintain-job-1785379797408-q7vbb          0/1   Error       0                  10m
velero                   velero-rt-default-kopia-maintain-job-1785380007518-bqmp6          0/1   Error       0                  7m20s
velero                   velero-rt-default-kopia-maintain-job-1785380266878-fd7m6          0/1   Error       0                  3m1s
velero                   well-known-default-kopia-maintain-job-1785379621373-4qnss         0/1   Error       0                  13m
velero                   well-known-default-kopia-maintain-job-1785380104068-hvpfw         0/1   Error       0                  5m43s
velero                   well-known-default-kopia-maintain-job-1785380359382-v4q2f         0/1   Error       0                  88s
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           246d
argocd                   argocd-notifications-controller                   1/1     1            1           137d
argocd                   argocd-redis                                      1/1     1            1           246d
argocd                   argocd-repo-server                                2/2     2            2           246d
argocd                   argocd-server                                     2/2     2            2           246d
awx                      awx-operator-controller-manager                   1/1     1            1           267d
awx                      my-awx-task                                       1/1     1            1           267d
awx                      my-awx-web                                        1/1     1            1           267d
bentopdf                 bentopdf                                          1/1     1            1           242d
cert-manager             cert-manager                                      1/1     1            1           241d
cert-manager             cert-manager-cainjector                           1/1     1            1           241d
cert-manager             cert-manager-webhook                              1/1     1            1           241d
echo-server              echo-server                                       1/1     1            1           136d
external-secrets         external-secrets                                  1/1     1            1           242d
external-secrets         external-secrets-cert-controller                  1/1     1            1           242d
external-secrets         external-secrets-webhook                          1/1     1            1           242d
gatus                    gatus                                             1/1     1            1           225d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           247d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           266d
kube-system              cilium-operator                                   1/1     1            1           243d
kube-system              clustermesh-apiserver                             1/1     1            1           235d
kube-system              coredns                                           2/2     2            2           268d
kube-system              hubble-relay                                      1/1     1            1           243d
kube-system              hubble-ui                                         1/1     1            1           243d
kube-system              metrics-server                                    1/1     1            1           267d
kube-system              tetragon-operator                                 1/1     1            1           222d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           229d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           229d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           229d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           229d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           229d
monitoring               bgpalerter                                        1/1     1            1           227d
monitoring               monitoring-grafana                                2/2     2            2           109d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           109d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           109d
monitoring               snmp-exporter                                     1/1     1            1           229d
monitoring               thanos-query                                      2/2     2            2           230d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           266d
pihole                   pihole                                            1/1     1            1           242d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           230d
velero                   velero                                            1/1     1            1           246d
velero                   velero-ui                                         1/1     1            1           246d
well-known               well-known                                        1/1     1            1           224d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     246d
awx            my-awx-postgres-15                                     1/1     267d
cilium-spire   spire-server                                           1/1     243d
logging        loki                                                   1/1     222d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     109d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     109d
monitoring     thanos-compactor                                       1/1     230d
monitoring     thanos-store                                           2/2     230d
seaweedfs      seaweedfs-filer                                        2/2     231d
seaweedfs      seaweedfs-master                                       3/3     231d
seaweedfs      seaweedfs-volume                                       2/2     231d
synology-csi   synology-csi-controller                                1/1     244d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   266d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               235d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 243d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                241d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 243d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 243d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   246d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        245d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        242d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        136d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   225d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        230d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        229d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        234d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        245d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        229d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        230d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        247d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        231d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        231d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        246d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   224d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 267d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 244d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 243d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 225d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 222d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 244d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 244d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 230d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 230d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 230d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 109d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 244d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 244d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 247d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 231d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 231d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 231d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 231d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 231d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   500Gi      RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 231d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   500Gi      RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 231d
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
monitoring          	monitoring            	20      	2026-07-27 01:38:18.157238752 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	9       	2026-07-07 02:57:34.790670101 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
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
daily-backup    Enabled   0 2 * * *   60m          246d   
weekly-backup   Enabled   0 3 * * 0   4d           246d   
```

## Warning Events (Recent)
```
NAMESPACE                LAST SEEN   TYPE      REASON                 OBJECT                                                              MESSAGE
velero                   108m        Warning   BackoffLimitExceeded   job/well-known-default-kopia-maintain-job-1785373919297             Job has reached the specified backoff limit
velero                   108m        Warning   BackoffLimitExceeded   job/argocd-default-kopia-maintain-job-1785373937379                 Job has reached the specified backoff limit
velero                   108m        Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1785373952430                    Job has reached the specified backoff limit
velero                   107m        Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1785373970548   Job has reached the specified backoff limit
velero                   107m        Warning   BackoffLimitExceeded   job/logging-default-kopia-maintain-job-1785373987624                Job has reached the specified backoff limit
velero                   107m        Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1785374004689             Job has reached the specified backoff limit
velero                   107m        Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1785374011849                 Job has reached the specified backoff limit
velero                   106m        Warning   BackoffLimitExceeded   job/seaweedfs-default-kopia-maintain-job-1785374016969              Job has reached the specified backoff limit
velero                   104m        Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1785374164943                    Job has reached the specified backoff limit
velero                   104m        Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1785374182014   Job has reached the specified backoff limit
velero                   103m        Warning   BackoffLimitExceeded   job/logging-default-kopia-maintain-job-1785374199103                Job has reached the specified backoff limit
velero                   103m        Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1785374217161             Job has reached the specified backoff limit
velero                   103m        Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1785374225224                 Job has reached the specified backoff limit
velero                   103m        Warning   BackoffLimitExceeded   job/seaweedfs-default-kopia-maintain-job-1785374230283              Job has reached the specified backoff limit
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
