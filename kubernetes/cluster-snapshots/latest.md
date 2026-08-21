# K8s Cluster Snapshot

**Date:** 2026-08-21 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 24 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 135 |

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
nlk8s-ctrl01   Ready    control-plane   290d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   288d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.14-12-pve (amd64)      containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   290d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node01    Ready    worker          289d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node02    Ready    worker          289d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node03    Ready    worker          289d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node04    Ready    worker          289d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
```

## Unhealthy Pods
```
velero                   argocd-default-kopia-maintain-job-1787280572070-4mgkb             0/1   Error       0                 11m
velero                   argocd-default-kopia-maintain-job-1787280872021-6vmxs             0/1   Error       0                 6m18s
velero                   argocd-default-kopia-maintain-job-1787281168115-ll8wj             0/1   Error       0                 82s
velero                   awx-default-kopia-maintain-job-1787280510509-kmqj9                0/1   Error       0                 12m
velero                   awx-default-kopia-maintain-job-1787280810506-7l42k                0/1   Error       0                 7m20s
velero                   awx-default-kopia-maintain-job-1787281110511-l299g                0/1   Error       0                 2m20s
velero                   cilium-spire-default-kopia-maintain-job-1787280527595-fb4mp       0/1   Error       0                 12m
velero                   cilium-spire-default-kopia-maintain-job-1787280827563-z94zt       0/1   Error       0                 7m3s
velero                   cilium-spire-default-kopia-maintain-job-1787281127605-8kr9g       0/1   Error       0                 2m3s
velero                   gatus-default-kopia-maintain-job-1787280589143-ckvz5              0/1   Error       0                 11m
velero                   gatus-default-kopia-maintain-job-1787280889093-6ftzl              0/1   Error       0                 6m1s
velero                   gatus-default-kopia-maintain-job-1787281185258-kppbk              0/1   Error       0                 65s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787280532pxbqd   0/1   Error       0                 11m
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787280832krczv   0/1   Error       0                 6m58s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787281131r6zg5   0/1   Error       0                 119s
velero                   logging-default-kopia-maintain-job-1787280595288-4gf4x            0/1   Error       0                 10m
velero                   logging-default-kopia-maintain-job-1787280893176-4m9gs            0/1   Error       0                 5m57s
velero                   logging-default-kopia-maintain-job-1787281190367-hwr4s            0/1   Error       0                 60s
velero                   monitoring-default-kopia-maintain-job-1787280550741-s8rzt         0/1   Error       0                 11m
velero                   monitoring-default-kopia-maintain-job-1787280849739-cc5x2         0/1   Error       0                 6m41s
velero                   monitoring-default-kopia-maintain-job-1787281147775-r86z8         0/1   Error       0                 103s
velero                   well-known-default-kopia-maintain-job-1787280555941-q7v67         0/1   Error       0                 11m
velero                   well-known-default-kopia-maintain-job-1787280854937-hpx94         0/1   Error       0                 6m36s
velero                   well-known-default-kopia-maintain-job-1787281151998-bl9ll         0/1   Error       0                 98s
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           268d
argocd                   argocd-notifications-controller                   1/1     1            1           159d
argocd                   argocd-redis                                      1/1     1            1           268d
argocd                   argocd-repo-server                                2/2     2            2           268d
argocd                   argocd-server                                     2/2     2            2           268d
awx                      awx-operator-controller-manager                   1/1     1            1           289d
awx                      my-awx-task                                       1/1     1            1           289d
awx                      my-awx-web                                        1/1     1            1           289d
bentopdf                 bentopdf                                          1/1     1            1           264d
cert-manager             cert-manager                                      1/1     1            1           263d
cert-manager             cert-manager-cainjector                           1/1     1            1           263d
cert-manager             cert-manager-webhook                              1/1     1            1           263d
echo-server              echo-server                                       1/1     1            1           158d
external-secrets         external-secrets                                  1/1     1            1           264d
external-secrets         external-secrets-cert-controller                  1/1     1            1           264d
external-secrets         external-secrets-webhook                          1/1     1            1           264d
gatus                    gatus                                             1/1     1            1           247d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           269d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           288d
kube-system              cilium-operator                                   1/1     1            1           265d
kube-system              clustermesh-apiserver                             1/1     1            1           257d
kube-system              coredns                                           2/2     2            2           290d
kube-system              hubble-relay                                      1/1     1            1           265d
kube-system              hubble-ui                                         1/1     1            1           265d
kube-system              metrics-server                                    1/1     1            1           289d
kube-system              tetragon-operator                                 1/1     1            1           244d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           251d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           251d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           251d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           251d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           251d
monitoring               bgpalerter                                        1/1     1            1           249d
monitoring               monitoring-grafana                                2/2     2            2           131d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           131d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           131d
monitoring               snmp-exporter                                     1/1     1            1           251d
monitoring               thanos-query                                      2/2     2            2           252d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           288d
pihole                   pihole                                            1/1     1            1           264d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           252d
velero                   velero                                            1/1     1            1           268d
velero                   velero-ui                                         1/1     1            1           268d
well-known               well-known                                        1/1     1            1           246d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     268d
awx            my-awx-postgres-15                                     1/1     289d
cilium-spire   spire-server                                           1/1     265d
logging        loki                                                   1/1     244d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     131d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     131d
monitoring     thanos-compactor                                       1/1     252d
monitoring     thanos-store                                           2/2     252d
seaweedfs      seaweedfs-filer                                        2/2     253d
seaweedfs      seaweedfs-master                                       3/3     253d
seaweedfs      seaweedfs-volume                                       2/2     21d
synology-csi   synology-csi-controller                                1/1     266d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   288d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               257d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 265d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                263d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 265d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 265d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   268d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        267d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        264d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        158d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   247d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        252d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        251d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        256d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        267d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        251d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        252d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        269d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        253d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        253d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        268d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   246d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 289d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 266d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 265d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 247d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 244d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 266d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 266d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 252d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 252d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 252d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 131d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 266d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 266d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 269d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 253d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 253d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 253d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 253d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 253d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 253d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 253d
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
monitoring          	monitoring            	29      	2026-08-18 18:04:32.800582493 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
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
daily-backup    Enabled   0 2 * * *   60m          268d   false
weekly-backup   Enabled   0 3 * * 0   5d           268d   false
```

## Warning Events (Recent)
```
NAMESPACE       LAST SEEN   TYPE      REASON                 OBJECT                                                              MESSAGE
velero          57m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1787277810473                    Job has reached the specified backoff limit
velero          57m         Warning   BackoffLimitExceeded   job/cilium-spire-default-kopia-maintain-job-1787277827553           Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1787277832661   Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1787277852747             Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/well-known-default-kopia-maintain-job-1787277857865             Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/argocd-default-kopia-maintain-job-1787277874959                 Job has reached the specified backoff limit
velero          55m         Warning   BackoffLimitExceeded   job/gatus-default-kopia-maintain-job-1787277893082                  Job has reached the specified backoff limit
velero          55m         Warning   BackoffLimitExceeded   job/logging-default-kopia-maintain-job-1787277898197                Job has reached the specified backoff limit
default         52m         Warning   SystemOOM              node/nlk8s-node04                                              System OOM encountered, victim process: grafana, pid: 1568701
monitoring      52m         Warning   Unhealthy              pod/monitoring-kube-prometheus-operator-67d8d4c647-vwbbr            Readiness probe failed: Get "https://10.0.0.196:10250/healthz": net/http: request canceled while waiting for connection (Client.Timeout exceeded while awaiting headers)
default         52m         Warning   SystemOOM              node/nlk8s-node04                                              System OOM encountered, victim process: grafana, pid: 2055777
default         52m         Warning   SystemOOM              node/nlk8s-node04                                              System OOM encountered, victim process: clustermesh-api, pid: 1559452
monitoring      52m         Warning   Unhealthy              pod/monitoring-kube-prometheus-operator-67d8d4c647-vwbbr            Liveness probe failed: Get "https://10.0.0.196:10250/healthz": net/http: request canceled (Client.Timeout exceeded while awaiting headers)
kube-system     52m         Warning   Unhealthy              pod/clustermesh-apiserver-6c8cd7bb6f-ctst4                          Readiness probe failed: Get "http://10.0.0.158:9880/readyz": dial tcp 10.0.0.158:9880: connect: connection refused
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
