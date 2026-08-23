# K8s Cluster Snapshot

**Date:** 2026-08-23 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 24 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 155 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.36.3 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 180 |
| Services | 87 |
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
nlk8s-ctrl01   Ready    control-plane   292d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   290d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.14-12-pve (amd64)      containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   292d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node01    Ready    worker          291d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node02    Ready    worker          291d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node03    Ready    worker          291d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node04    Ready    worker          291d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
```

## Unhealthy Pods
```
velero                   argocd-default-kopia-maintain-job-1787453380969-4pdlh             0/1   Error       0                 11m
velero                   argocd-default-kopia-maintain-job-1787453627773-wrv4c             0/1   Error       0                 7m4s
velero                   argocd-default-kopia-maintain-job-1787453927774-rxpvx             0/1   Error       0                 2m4s
velero                   awx-default-kopia-maintain-job-1787453343807-2jczf                0/1   Error       0                 11m
velero                   awx-default-kopia-maintain-job-1787453687051-cwd2w                0/1   Error       0                 6m4s
velero                   awx-default-kopia-maintain-job-1787453986039-tb6jb                0/1   Error       0                 65s
velero                   cilium-spire-default-kopia-maintain-job-1787453396996-cstbh       0/1   Error       0                 10m
velero                   cilium-spire-default-kopia-maintain-job-1787453644804-zfq82       0/1   Error       0                 6m47s
velero                   cilium-spire-default-kopia-maintain-job-1787453945808-5gn89       0/1   Error       0                 106s
velero                   gatus-default-kopia-maintain-job-1787453359848-j87xq              0/1   Error       0                 11m
velero                   gatus-default-kopia-maintain-job-1787453703088-q8mbf              0/1   Error       0                 5m48s
velero                   gatus-default-kopia-maintain-job-1787454005223-4zrmn              0/1   Error       0                 46s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787453364s2r62   0/1   Error       0                 11m
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787453708vmg8s   0/1   Error       0                 5m43s
velero                   kubernetes-dashboard-default-kopia-maintain-job-1787454013twtkt   0/1   Error       0                 38s
velero                   logging-default-kopia-maintain-job-1787453402059-l2pwm            0/1   Error       0                 10m
velero                   logging-default-kopia-maintain-job-1787453649852-24t77            0/1   Error       0                 6m42s
velero                   logging-default-kopia-maintain-job-1787453949842-4jp9f            0/1   Error       0                 102s
velero                   monitoring-default-kopia-maintain-job-1787453418118-gstwb         0/1   Error       0                 10m
velero                   monitoring-default-kopia-maintain-job-1787453665895-vwn4r         0/1   Error       0                 6m26s
velero                   monitoring-default-kopia-maintain-job-1787453965879-j6x52         0/1   Error       0                 86s
velero                   well-known-default-kopia-maintain-job-1787453327772-nb468         0/1   Error       0                 12m
velero                   well-known-default-kopia-maintain-job-1787453671016-nkhz4         0/1   Error       0                 6m20s
velero                   well-known-default-kopia-maintain-job-1787453969997-b8j27         0/1   Error       0                 81s
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           270d
argocd                   argocd-notifications-controller                   1/1     1            1           161d
argocd                   argocd-redis                                      1/1     1            1           270d
argocd                   argocd-repo-server                                2/2     2            2           270d
argocd                   argocd-server                                     2/2     2            2           270d
awx                      awx-operator-controller-manager                   1/1     1            1           291d
awx                      my-awx-task                                       1/1     1            1           291d
awx                      my-awx-web                                        1/1     1            1           291d
bentopdf                 bentopdf                                          1/1     1            1           266d
cert-manager             cert-manager                                      1/1     1            1           265d
cert-manager             cert-manager-cainjector                           1/1     1            1           265d
cert-manager             cert-manager-webhook                              1/1     1            1           265d
echo-server              echo-server                                       1/1     1            1           160d
external-secrets         external-secrets                                  1/1     1            1           266d
external-secrets         external-secrets-cert-controller                  1/1     1            1           266d
external-secrets         external-secrets-webhook                          1/1     1            1           266d
gatus                    gatus                                             1/1     1            1           249d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           271d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           290d
kube-system              cilium-operator                                   1/1     1            1           267d
kube-system              clustermesh-apiserver                             1/1     1            1           259d
kube-system              coredns                                           2/2     2            2           292d
kube-system              hubble-relay                                      1/1     1            1           267d
kube-system              hubble-ui                                         1/1     1            1           267d
kube-system              metrics-server                                    1/1     1            1           291d
kube-system              tetragon-operator                                 1/1     1            1           246d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           253d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           253d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           253d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           253d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           253d
monitoring               bgpalerter                                        1/1     1            1           251d
monitoring               monitoring-grafana                                2/2     2            2           133d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           133d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           133d
monitoring               snmp-exporter                                     1/1     1            1           253d
monitoring               thanos-query                                      2/2     2            2           254d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           290d
pihole                   pihole                                            1/1     1            1           266d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           254d
velero                   velero                                            1/1     1            1           270d
velero                   velero-ui                                         1/1     1            1           270d
well-known               well-known                                        1/1     1            1           248d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     270d
awx            my-awx-postgres-15                                     1/1     291d
cilium-spire   spire-server                                           1/1     267d
logging        loki                                                   1/1     246d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     133d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     133d
monitoring     thanos-compactor                                       1/1     254d
monitoring     thanos-store                                           2/2     254d
seaweedfs      seaweedfs-filer                                        2/2     255d
seaweedfs      seaweedfs-master                                       3/3     255d
seaweedfs      seaweedfs-volume                                       2/2     23d
synology-csi   synology-csi-controller                                1/1     268d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   290d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               259d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 267d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                265d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 267d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 267d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   270d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        269d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        266d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        160d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   249d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        254d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        253d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        258d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        269d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        253d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        254d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        271d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        255d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        255d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        270d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   248d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 291d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 268d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 267d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 249d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 246d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 268d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 268d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 254d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 254d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 254d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 133d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 268d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 268d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 271d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 255d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 255d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 255d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 255d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 255d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 255d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 255d
```

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	10      	2026-08-22 21:03:45.885765007 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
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
daily-backup    Enabled   0 2 * * *   60m          270d   false
weekly-backup   Enabled   0 3 * * 0   6s           270d   false
```

## Warning Events (Recent)
```
NAMESPACE       LAST SEEN   TYPE      REASON                 OBJECT                                                              MESSAGE
velero          60m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1787450387069                    Job has reached the specified backoff limit
velero          60m         Warning   BackoffLimitExceeded   job/gatus-default-kopia-maintain-job-1787450407110                  Job has reached the specified backoff limit
velero          60m         Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1787450412176   Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/argocd-default-kopia-maintain-job-1787450627806                 Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/cilium-spire-default-kopia-maintain-job-1787450645036           Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/logging-default-kopia-maintain-job-1787450650153                Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/monitoring-default-kopia-maintain-job-1787450667205             Job has reached the specified backoff limit
velero          56m         Warning   BackoffLimitExceeded   job/well-known-default-kopia-maintain-job-1787450672263             Job has reached the specified backoff limit
velero          55m         Warning   BackoffLimitExceeded   job/awx-default-kopia-maintain-job-1787450688310                    Job has reached the specified backoff limit
velero          55m         Warning   BackoffLimitExceeded   job/gatus-default-kopia-maintain-job-1787450705385                  Job has reached the specified backoff limit
velero          55m         Warning   BackoffLimitExceeded   job/kubernetes-dashboard-default-kopia-maintain-job-1787450710452   Job has reached the specified backoff limit
ingress-nginx   54m         Warning   BackOff                pod/ingress-nginx-controller-8445475547-kr7kz                       Back-off restarting failed container controller in pod ingress-nginx-controller-8445475547-kr7kz_ingress-nginx(bae45ef0-a240-422c-8022-ccfdc731cf5e)
ingress-nginx   54m         Warning   BackOff                pod/ingress-nginx-controller-8445475547-6zqqc                       Back-off restarting failed container controller in pod ingress-nginx-controller-8445475547-6zqqc_ingress-nginx(123adc09-b6ec-44f2-b0aa-4bb581315d2f)
monitoring      53m         Warning   Unhealthy              pod/monitoring-grafana-6c7c5dfd7b-xfrlh                             Readiness probe failed: Get "http://10.0.0.187:3000/api/health": context deadline exceeded (Client.Timeout exceeded while awaiting headers)
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
