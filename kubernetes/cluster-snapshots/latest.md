# K8s Cluster Snapshot

**Date:** 2026-09-05 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 14 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 40 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.36.3 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 174 |
| Services | 91 |
| PVCs | 23 |
| Helm Releases | 15 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 20 |
| Certificates | 22 |

## Nodes
```
NAME                 STATUS     ROLES           AGE    VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION             CONTAINER-RUNTIME
nlk8s-ctrl01   Ready      control-plane   305d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-ctrl02   Ready      control-plane   303d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   6.17.13-3-pve (amd64)      containerd://2.1.5
nlk8s-ctrl03   Ready      control-plane   305d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node01    NotReady   worker          304d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-30-generic (amd64)   containerd://2.1.5
nlk8s-node02    Ready      worker          304d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-30-generic (amd64)   containerd://2.1.5
nlk8s-node03    Ready      worker          304d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-30-generic (amd64)   containerd://2.1.5
nlk8s-node04    Ready      worker          304d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-30-generic (amd64)   containerd://2.1.5
```

## Unhealthy Pods
```
awx                      awx-operator-controller-manager-6ffdf98f6-m9gvc                   2/2   Terminating        2 (10d ago)     11d
cnpg-system              cnpg-cloudnative-pg-6d8bdc546d-xtt94                              1/1   Terminating        1 (10d ago)     11d
kube-system              kube-proxy-qn8md                                                  0/1   CrashLoopBackOff   3263 (4m ago)   19d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner-75b84759cfskglb   1/1   Terminating        2 (10d ago)     11d
velero                   awx-default-kopia-maintain-job-1788576391611-bfs4m                0/1   Error              0               14m
velero                   awx-default-kopia-maintain-job-1788576696640-vckls                0/1   Error              0               9m8s
velero                   awx-default-kopia-maintain-job-1788577003671-75b4s                0/1   Error              0               4m1s
velero                   monitoring-default-kopia-maintain-job-1788576396640-b7txf         0/1   Error              0               14m
velero                   monitoring-default-kopia-maintain-job-1788576700672-cv2rv         0/1   Error              0               9m4s
velero                   monitoring-default-kopia-maintain-job-1788576991612-r856x         0/1   Error              0               4m13s
velero                   node-agent-55hgg                                                  1/1   Terminating        1 (11d ago)     11d
velero                   pihole-default-kopia-maintain-job-1788576401668-8xpzl             0/1   Error              0               14m
velero                   pihole-default-kopia-maintain-job-1788576691611-bt4gg             0/1   Error              0               9m13s
velero                   pihole-default-kopia-maintain-job-1788576998640-p4n4r             0/1   Error              0               4m6s
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           283d
argocd                   argocd-notifications-controller                   1/1     1            1           174d
argocd                   argocd-redis                                      1/1     1            1           283d
argocd                   argocd-repo-server                                2/2     2            2           283d
argocd                   argocd-server                                     2/2     2            2           283d
awx                      awx-operator-controller-manager                   1/1     1            1           304d
awx                      my-awx-task                                       1/1     1            1           304d
awx                      my-awx-web                                        1/1     1            1           304d
bentopdf                 bentopdf                                          1/1     1            1           279d
cert-manager             cert-manager                                      1/1     1            1           278d
cert-manager             cert-manager-cainjector                           1/1     1            1           278d
cert-manager             cert-manager-webhook                              1/1     1            1           278d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           12d
echo-server              echo-server                                       1/1     1            1           173d
external-secrets         external-secrets                                  1/1     1            1           279d
external-secrets         external-secrets-cert-controller                  1/1     1            1           279d
external-secrets         external-secrets-webhook                          1/1     1            1           279d
gatus                    gatus                                             1/1     1            1           262d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           284d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           303d
kube-system              cilium-operator                                   1/1     1            1           280d
kube-system              clustermesh-apiserver                             1/1     1            1           272d
kube-system              coredns                                           2/2     2            2           305d
kube-system              hubble-relay                                      1/1     1            1           280d
kube-system              hubble-ui                                         1/1     1            1           280d
kube-system              metrics-server                                    1/1     1            1           304d
kube-system              tetragon-operator                                 1/1     1            1           259d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           266d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           266d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           266d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           266d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           266d
monitoring               bgpalerter                                        1/1     1            1           264d
monitoring               monitoring-grafana                                2/2     2            2           146d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           146d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           146d
monitoring               snmp-exporter                                     1/1     1            1           266d
monitoring               thanos-query                                      2/2     2            2           267d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           303d
pihole                   pihole                                            1/1     1            1           279d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           267d
velero                   velero                                            1/1     1            1           283d
velero                   velero-ui                                         1/1     1            1           283d
well-known               well-known                                        1/1     1            1           261d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     283d
awx            my-awx-postgres-15                                     1/1     304d
cilium-spire   spire-server                                           1/1     280d
logging        loki                                                   1/1     259d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     146d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     146d
monitoring     thanos-compactor                                       1/1     267d
monitoring     thanos-store                                           2/2     267d
seaweedfs      seaweedfs-filer                                        2/2     268d
seaweedfs      seaweedfs-master                                       3/3     268d
seaweedfs      seaweedfs-volume                                       2/2     36d
synology-csi   synology-csi-controller                                1/1     281d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   303d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               272d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 280d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                278d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 280d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 280d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   283d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        282d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        279d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        173d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   262d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        267d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        266d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        271d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        282d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        266d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        267d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        284d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        268d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        268d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        283d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   261d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 304d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 281d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 280d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 262d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 259d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 281d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 281d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 267d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 267d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 267d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 146d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 281d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 281d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 284d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 268d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 268d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 268d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 268d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 268d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 268d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 268d
seaweedfs      seaweedfs-filer-meta-1                                                                                           Bound    pvc-b3e80722-e28b-4906-a645-171727590129   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 11d
seaweedfs      seaweedfs-filer-meta-2                                                                                           Bound    pvc-2b2bd706-89a6-4a50-a197-29c1f5f8c22d   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 12d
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
monitoring          	monitoring            	35      	2026-08-25 22:59:17.970226763 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	18      	2026-08-26 15:19:20.669096641 +0000 UTC	deployed	seaweedfs-4.44.0                      	4.44       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
tetragon            	kube-system           	7       	2025-12-20 22:35:40.030282504 +0000 UTC	deployed	tetragon-1.6.0                        	1.6.0      
```

## ArgoCD Applications
```
NAMESPACE   NAME          SYNC STATUS   HEALTH STATUS
argocd      bentopdf      Synced        Healthy
argocd      echo-server   Synced        Healthy
argocd      pihole        Synced        Healthy
argocd      velero        Synced        Progressing
```

## Velero Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          283d   false
weekly-backup   Enabled   0 3 * * 0   6d           283d   false
```

## Warning Events (Recent)
```
NAMESPACE     LAST SEEN   TYPE      REASON                 OBJECT                                                    MESSAGE
velero        59m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1788573691604       Job has reached the specified backoff limit
velero        59m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1788573696639          Job has reached the specified backoff limit
velero        59m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1788573702666   Job has reached the specified backoff limit
velero        54m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1788573991605   Job has reached the specified backoff limit
velero        54m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1788573996632       Job has reached the specified backoff limit
velero        54m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1788574001661          Job has reached the specified backoff limit
kube-system   53m         Warning   Unhealthy              pod/etcd-nlk8s-ctrl01                               Readiness probe failed: HTTP probe failed with statuscode: 503
velero        49m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1788574291605       Job has reached the specified backoff limit
velero        49m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1788574295647          Job has reached the specified backoff limit
velero        49m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1788574300675   Job has reached the specified backoff limit
velero        44m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1788574591606       Job has reached the specified backoff limit
velero        44m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1788574595642          Job has reached the specified backoff limit
velero        44m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1788574599667   Job has reached the specified backoff limit
velero        39m         Warning   BackoffLimitExceeded   job/pihole-default-kopia-maintain-job-1788574891606       Job has reached the specified backoff limit
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
