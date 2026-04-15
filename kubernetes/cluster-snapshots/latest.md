# K8s Cluster Snapshot

**Date:** 2026-04-15 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: ⚠️ DEGRADED

| Check | Status |
|-------|--------|
| Unhealthy Pods | 2 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 25 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 153 |
| Services | 82 |
| PVCs | 21 |
| Helm Releases | 14 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 14 |
| Certificates | 12 |

## Nodes
```
NAME                 STATUS   ROLES           AGE    VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION      CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   162d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.0-19-generic   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   160d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.2-2-pve        containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   162d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.0-19-generic   containerd://2.1.5
nlk8s-node01    Ready    worker          161d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-106-generic   containerd://2.1.5
nlk8s-node02    Ready    worker          161d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-106-generic   containerd://2.1.5
nlk8s-node03    Ready    worker          161d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-101-generic   containerd://2.1.5
nlk8s-node04    Ready    worker          161d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-101-generic   containerd://2.1.5
```

## Unhealthy Pods
```
awx                      awx-instance-group-fix-29603700-d4n85                             0/1   Error       0               67s
awx                      awx-instance-group-fix-29603700-qwhbq                             0/1   Error       0               55s
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           140d
argocd                   argocd-notifications-controller                   1/1     1            1           31d
argocd                   argocd-redis                                      1/1     1            1           140d
argocd                   argocd-repo-server                                2/2     2            2           140d
argocd                   argocd-server                                     2/2     2            2           140d
awx                      awx-operator-controller-manager                   1/1     1            1           161d
awx                      my-awx-task                                       1/1     1            1           161d
awx                      my-awx-web                                        1/1     1            1           161d
bentopdf                 bentopdf                                          1/1     1            1           136d
cert-manager             cert-manager                                      1/1     1            1           135d
cert-manager             cert-manager-cainjector                           1/1     1            1           135d
cert-manager             cert-manager-webhook                              1/1     1            1           135d
echo-server              echo-server                                       1/1     1            1           30d
external-secrets         external-secrets                                  1/1     1            1           136d
external-secrets         external-secrets-cert-controller                  1/1     1            1           136d
external-secrets         external-secrets-webhook                          1/1     1            1           136d
gatus                    gatus                                             1/1     1            1           119d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           141d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           160d
kube-system              cilium-operator                                   1/1     1            1           137d
kube-system              clustermesh-apiserver                             1/1     1            1           129d
kube-system              coredns                                           2/2     2            2           162d
kube-system              hubble-relay                                      1/1     1            1           137d
kube-system              hubble-ui                                         1/1     1            1           137d
kube-system              metrics-server                                    1/1     1            1           161d
kube-system              tetragon-operator                                 1/1     1            1           116d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           123d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           123d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           123d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           123d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           123d
monitoring               bgpalerter                                        1/1     1            1           121d
monitoring               monitoring-grafana                                2/2     2            2           3d13h
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           3d13h
monitoring               monitoring-kube-state-metrics                     1/1     1            1           3d13h
monitoring               snmp-exporter                                     1/1     1            1           123d
monitoring               thanos-query                                      2/2     2            2           124d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           160d
pihole                   pihole                                            1/1     1            1           136d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           124d
velero                   velero                                            1/1     1            1           140d
velero                   velero-ui                                         1/1     1            1           140d
well-known               well-known                                        1/1     1            1           118d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     140d
awx            my-awx-postgres-15                                     1/1     161d
cilium-spire   spire-server                                           1/1     137d
logging        loki                                                   1/1     116d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     3d13h
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     3d13h
monitoring     thanos-compactor                                       1/1     124d
monitoring     thanos-store                                           2/2     124d
seaweedfs      seaweedfs-filer                                        2/2     125d
seaweedfs      seaweedfs-master                                       3/3     125d
seaweedfs      seaweedfs-volume                                       2/2     125d
synology-csi   synology-csi-controller                                1/1     138d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   160d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               129d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 137d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                135d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 137d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 137d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   140d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        139d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        136d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        30d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   119d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        124d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        123d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        128d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        139d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        123d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        124d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        141d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        125d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        125d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        140d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   118d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 161d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 138d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 137d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 119d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 116d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 138d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 138d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 124d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 124d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 124d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 3d13h
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 138d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 138d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 141d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 125d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 125d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 125d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 125d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 125d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   500Gi      RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 125d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   500Gi      RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 125d
```

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	9       	2026-03-15 17:16:45.748376325 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	20      	2025-12-12 16:06:57.516153767 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets    	external-secrets      	2       	2025-12-16 13:20:23.175188029 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	10      	2026-04-07 15:29:48.999766898 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent           	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	11      	2026-03-18 12:53:15.398191575 +0000 UTC	deployed	loki-6.46.0                           	3.5.7      
monitoring          	monitoring            	1       	2026-04-11 13:19:46.477245766 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	4       	2026-03-24 23:55:06.526656769 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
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
daily-backup    Enabled   0 2 * * *   60m          140d   
weekly-backup   Enabled   0 3 * * 0   3d           140d   
```

## Warning Events (Recent)
```
NAMESPACE     LAST SEEN   TYPE      REASON                 OBJECT                                  MESSAGE
awx           86m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603615     Job has reached the specified backoff limit
awx           81m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603620     Job has reached the specified backoff limit
awx           76m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603625     Job has reached the specified backoff limit
awx           70m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603630     Job has reached the specified backoff limit
awx           66m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603635     Job has reached the specified backoff limit
awx           60m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603640     Job has reached the specified backoff limit
awx           56m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603645     Job has reached the specified backoff limit
awx           50m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603650     Job has reached the specified backoff limit
kube-system   50m         Warning   Unhealthy              pod/etcd-nlk8s-ctrl01             Readiness probe failed: HTTP probe failed with statuscode: 503
kube-system   48m         Warning   Unhealthy              pod/etcd-nlk8s-ctrl01             Readiness probe failed: Get "http://127.0.0.1:2381/readyz": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
awx           45m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603655     Job has reached the specified backoff limit
awx           41m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603660     Job has reached the specified backoff limit
monitoring    36m         Warning   Unhealthy              pod/bgpalerter-596d7b756b-dkn62         Readiness probe failed: Get "http://10.0.2.130:8011/status": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
awx           36m         Warning   BackoffLimitExceeded   job/awx-instance-group-fix-29603665     Job has reached the specified backoff limit
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
