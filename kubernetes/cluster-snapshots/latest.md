# K8s Cluster Snapshot

**Date:** 2026-08-18 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 24 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 100 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.36.3 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 179 |
| Services | 84 |
| PVCs | 21 |
| Helm Releases | 14 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 17 |
| Certificates | 21 |

## Nodes
```
NAME                 STATUS   ROLES           AGE    VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION             CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   287d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   285d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.14-12-pve (amd64)      containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   287d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node01    Ready    worker          286d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node02    Ready    worker          286d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node03    Ready    worker          286d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node04    Ready    worker          286d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
```

## Unhealthy Pods
```
velero                   argocd-default-kopia-maintain-job-1787021346381-cs2c2             0/1   Error       0               11m
velero                   argocd-default-kopia-maintain-job-1787021674672-q5srf             0/1   Error       0               6m8s
velero                   argocd-default-kopia-maintain-job-1787021946332-d7pwx             0/1   Error       0               96s
velero                   awx-default-kopia-maintain-job-1787021295209-6zkvs                0/1   Error       0               12m
velero                   awx-default-kopia-maintain-job-1787021625462-4bwgh                0/1   Error       0               6m57s
velero                   awx-default-kopia-maintain-job-1787021895169-c8tqr                0/1   Error       0               2m27s
velero                   cilium-spire-default-kopia-maintain-job-1787021363425-f6htz       0/1   Error       0               11m
velero                   cilium-spire-default-kopia-maintain-job-1787021595168-l5j5s       0/1   Error       0               7m27s
velero                   cilium-spire-default-kopia-maintain-job-1787021963369-pq5x8       0/1   Error       0               79s
velero                   gatus-default-kopia-maintain-job-1787021367472-5d8sb              0/1   Error       0               11m
velero                   gatus-default-kopia-maintain-job-1787021599222-scjr9              0/1   Error       0               7m23s
velero                   gatus-default-kopia-maintain-job-1787021968437-tnxwh              0/1   Error       0               74s
velero                   kubernetes-dashboard-default-kopia-maintain-job-17870213126xjd8   0/1   Error       0               12m
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787021642fm5p6   0/1   Error       0               6m40s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787021912n9wlh   0/1   Error       0               2m10s
velero                   logging-default-kopia-maintain-job-1787021372521-xz7xk            0/1   Error       0               11m
velero                   logging-default-kopia-maintain-job-1787021604262-sqg9l            0/1   Error       0               7m18s
velero                   logging-default-kopia-maintain-job-1787021973508-g79kq            0/1   Error       0               69s
velero                   monitoring-default-kopia-maintain-job-1787021390564-s9bml         0/1   Error       0               10m
velero                   monitoring-default-kopia-maintain-job-1787021620302-zknbd         0/1   Error       0               7m2s
velero                   monitoring-default-kopia-maintain-job-1787021989624-9xxtn         0/1   Error       0               53s
velero                   well-known-default-kopia-maintain-job-1787021329302-hkdww         0/1   Error       0               11m
velero                   well-known-default-kopia-maintain-job-1787021658578-9ww8z         0/1   Error       0               6m24s
velero                   well-known-default-kopia-maintain-job-1787021929274-k6qdz         0/1   Error       0               113s
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           265d
argocd                   argocd-notifications-controller                   1/1     1            1           156d
argocd                   argocd-redis                                      1/1     1            1           265d
argocd                   argocd-repo-server                                2/2     2            2           265d
argocd                   argocd-server                                     2/2     2            2           265d
awx                      awx-operator-controller-manager                   1/1     1            1           286d
awx                      my-awx-task                                       1/1     1            1           286d
awx                      my-awx-web                                        1/1     1            1           286d
bentopdf                 bentopdf                                          1/1     1            1           261d
cert-manager             cert-manager                                      1/1     1            1           260d
cert-manager             cert-manager-cainjector                           1/1     1            1           260d
cert-manager             cert-manager-webhook                              1/1     1            1           260d
echo-server              echo-server                                       1/1     1            1           155d
external-secrets         external-secrets                                  1/1     1            1           261d
external-secrets         external-secrets-cert-controller                  1/1     1            1           261d
external-secrets         external-secrets-webhook                          1/1     1            1           261d
gatus                    gatus                                             1/1     1            1           244d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           266d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           285d
kube-system              cilium-operator                                   1/1     1            1           262d
kube-system              clustermesh-apiserver                             1/1     1            1           254d
kube-system              coredns                                           2/2     2            2           287d
kube-system              hubble-relay                                      1/1     1            1           262d
kube-system              hubble-ui                                         1/1     1            1           262d
kube-system              metrics-server                                    1/1     1            1           286d
kube-system              tetragon-operator                                 1/1     1            1           241d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           248d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           248d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           248d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           248d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           248d
monitoring               bgpalerter                                        1/1     1            1           246d
monitoring               monitoring-grafana                                2/2     2            2           128d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           128d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           128d
monitoring               snmp-exporter                                     1/1     1            1           248d
monitoring               thanos-query                                      2/2     2            2           249d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           285d
pihole                   pihole                                            1/1     1            1           261d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           249d
velero                   velero                                            1/1     1            1           265d
velero                   velero-ui                                         1/1     1            1           265d
well-known               well-known                                        1/1     1            1           243d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     265d
awx            my-awx-postgres-15                                     1/1     286d
cilium-spire   spire-server                                           1/1     262d
logging        loki                                                   1/1     241d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     128d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     128d
monitoring     thanos-compactor                                       1/1     249d
monitoring     thanos-store                                           2/2     249d
seaweedfs      seaweedfs-filer                                        2/2     250d
seaweedfs      seaweedfs-master                                       3/3     250d
seaweedfs      seaweedfs-volume                                       2/2     18d
synology-csi   synology-csi-controller                                1/1     263d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   285d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               254d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 262d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                260d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 262d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 262d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   265d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        264d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        261d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        155d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   244d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        249d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        248d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        253d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        264d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        248d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        249d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        266d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        250d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        250d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        265d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   243d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 286d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 263d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 262d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 244d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 241d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 263d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 263d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 249d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 249d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 249d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 128d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 263d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 263d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 266d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 250d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 250d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 250d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 250d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 250d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 250d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 250d
```

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	9       	2026-03-15 17:16:45.748376325 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	4       	2026-08-16 20:22:17.02474649 +0000 UTC 	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	23      	2026-08-16 19:52:42.423404071 +0000 UTC	deployed	cilium-1.20.0                         	1.20.0     
external-secrets    	external-secrets      	3       	2026-08-16 19:44:17.756739716 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	14      	2026-07-07 14:07:26.472035985 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	8       	2026-08-16 19:44:19.392287363 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	12      	2026-07-07 13:12:39.944244427 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
monitoring          	monitoring            	28      	2026-08-17 22:10:38.344267787 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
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
daily-backup    Enabled   0 2 * * *   60m          265d   false
weekly-backup   Enabled   0 3 * * 0   2d           265d   false
```

## Warning Events (Recent)
```
NAMESPACE     LAST SEEN   TYPE      REASON                 OBJECT                                                              MESSAGE
kube-system   58m         Warning   Unhealthy              pod/kube-apiserver-nlk8s-ctrl02                               Readiness probe failed: HTTP probe failed with statuscode: 500
velero        57m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1787018595217                    Job has reached the specified backoff limit
velero        56m         Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1787018614309   Job has reached the specified backoff limit
velero        56m         Warning   BackoffLimitExceeded   job/well-known-default-kopia-maintain-job-1787018630382             Job has reached the specified backoff limit
velero        56m         Warning   BackoffLimitExceeded   job/argocd-default-kopia-maintain-job-1787018647496                 Job has reached the specified backoff limit
velero        56m         Warning   BackoffLimitExceeded   job/cilium-spire-default-kopia-maintain-job-1787018664552           Job has reached the specified backoff limit
velero        56m         Warning   BackoffLimitExceeded   job/gatus-default-kopia-maintain-job-1787018670602                  Job has reached the specified backoff limit
velero        55m         Warning   BackoffLimitExceeded   job/logging-default-kopia-maintain-job-1787018674660                Job has reached the specified backoff limit
velero        55m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1787018691699             Job has reached the specified backoff limit
velero        52m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1787018895161             Job has reached the specified backoff limit
velero        52m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1787018899248                    Job has reached the specified backoff limit
velero        51m         Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1787018916297   Job has reached the specified backoff limit
velero        51m         Warning   BackoffLimitExceeded   job/well-known-default-kopia-maintain-job-1787018934327             Job has reached the specified backoff limit
velero        51m         Warning   BackoffLimitExceeded   job/argocd-default-kopia-maintain-job-1787018950476                 Job has reached the specified backoff limit
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
