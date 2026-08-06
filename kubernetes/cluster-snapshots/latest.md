# K8s Cluster Snapshot

**Date:** 2026-08-06 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 81 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 258 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 202 |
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
NAME                 STATUS     ROLES           AGE    VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION      CONTAINER-RUNTIME
nlk8s-ctrl01   Ready      control-plane   275d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.0-23-generic   containerd://2.1.5
nlk8s-ctrl02   Ready      control-plane   273d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.2-2-pve        containerd://2.1.5
nlk8s-ctrl03   NotReady   control-plane   275d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.0-19-generic   containerd://2.1.5
nlk8s-node01    Ready      worker          274d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-134-generic   containerd://2.1.5
nlk8s-node02    NotReady   worker          274d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-106-generic   containerd://2.1.5
nlk8s-node03    NotReady   worker          274d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-101-generic   containerd://2.1.5
nlk8s-node04    NotReady   worker          274d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-101-generic   containerd://2.1.5
```

## Unhealthy Pods
```
argocd                   argocd-application-controller-0                                   1/1   Terminating   0                  50d
argocd                   argocd-applicationset-controller-db66f5cb8-lmhs9                  0/1   Pending       0                  5m22s
argocd                   argocd-applicationset-controller-db66f5cb8-m8fkh                  1/1   Terminating   0                  144d
argocd                   argocd-notifications-controller-64789ccc8b-26cvm                  1/1   Terminating   0                  144d
argocd                   argocd-repo-server-7dfc645f84-84ld8                               0/1   Pending       0                  5m37s
argocd                   argocd-repo-server-7dfc645f84-npgtw                               1/1   Terminating   0                  87d
argocd                   argocd-repo-server-7dfc645f84-q6mbm                               0/1   Pending       0                  5m22s
argocd                   argocd-repo-server-7dfc645f84-qxz64                               1/1   Terminating   5 (7d23h ago)      87d
argocd                   argocd-server-64dd47d8bf-fkr26                                    1/1   Terminating   37 (51m ago)       29d
argocd                   argocd-server-64dd47d8bf-lk5rz                                    0/1   Pending       0                  5m23s
argocd                   argocd-server-64dd47d8bf-pn46c                                    0/1   Pending       0                  5m33s
argocd                   argocd-server-64dd47d8bf-wsbcr                                    1/1   Terminating   0                  143d
awx                      awx-operator-controller-manager-6ffdf98f6-hwvqf                   2/2   Terminating   20 (33m ago)       30d
awx                      my-awx-postgres-15-0                                              1/1   Terminating   0                  144d
awx                      my-awx-task-756d768868-k9sdd                                      4/4   Terminating   0                  132d
awx                      my-awx-task-756d768868-xs8gc                                      0/4   Pending       0                  5m22s
bentopdf                 bentopdf-85d6d55b9f-5mnjl                                         0/1   Pending       0                  5m37s
bentopdf                 bentopdf-85d6d55b9f-kfqzn                                         1/1   Terminating   1 (8d ago)         87d
cert-manager             cert-manager-75944f484-kg87v                                      1/1   Terminating   1 (18d ago)        29d
cert-manager             cert-manager-75944f484-vtvg7                                      0/1   Pending       0                  5m21s
cert-manager             cert-manager-cainjector-56b4cf957-5lxjh                           1/1   Terminating   3 (32m ago)        131d
cert-manager             cert-manager-webhook-5556f58976-95h7t                             1/1   Terminating   0                  131d
cilium-spire             spire-server-0                                                    2/2   Terminating   18 (51m ago)       29d
echo-server              echo-server-7b46895b56-fmz6l                                      1/1   Terminating   0                  143d
external-secrets         external-secrets-54bf5f9b8b-k7sk7                                 1/1   Terminating   0                  87d
external-secrets         external-secrets-54bf5f9b8b-rlbmf                                 0/1   Pending       0                  5m36s
external-secrets         external-secrets-cert-controller-785c7fcd8d-djx4f                 1/1   Terminating   0                  131d
external-secrets         external-secrets-webhook-69865bf7cd-mgrcc                         1/1   Terminating   0                  131d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2-8c85f5d4b-gdw9r                         1/1   Terminating   3 (7d23h ago)      29d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2-8c85f5d4b-ng8lb                         1/1   Terminating   26 (51m ago)       29d
ingress-nginx            ingress-nginx-controller-8445475547-52656                         0/1   Pending       0                  5m36s
ingress-nginx            ingress-nginx-controller-8445475547-bwczk                         1/1   Terminating   33 (19m ago)       4d19h
ingress-nginx            ingress-nginx-controller-8445475547-lk4fg                         0/1   Pending       0                  5m22s
ingress-nginx            ingress-nginx-controller-8445475547-mxdrc                         1/1   Terminating   30 (5d20h ago)     29d
kube-system              clustermesh-apiserver-6c96779765-rmrzt                            3/3   Terminating   46 (33m ago)       29d
kube-system              hubble-relay-7bc7f44865-glwjd                                     1/1   Terminating   0                  29d
kube-system              hubble-ui-6bb97d8894-nnkx5                                        2/2   Terminating   23 (51m ago)       29d
kube-system              metrics-server-56fb9549f4-kmrv4                                   1/1   Terminating   0                  131d
kube-system              tetragon-operator-f674b87f4-b29hg                                 1/1   Terminating   2 (8d ago)         87d
kube-system              tetragon-operator-f674b87f4-xdwhj                                 0/1   Pending       0                  5m37s
kubernetes-dashboard     kubernetes-dashboard-api-5579c66b6b-qw9sf                         0/1   Pending       0                  5m22s
kubernetes-dashboard     kubernetes-dashboard-api-5579c66b6b-ws62l                         1/1   Terminating   0                  87d
kubernetes-dashboard     kubernetes-dashboard-auth-8f5d95bd5-6f45d                         1/1   Terminating   0                  87d
kubernetes-dashboard     kubernetes-dashboard-auth-8f5d95bd5-r7ssq                         0/1   Pending       0                  5m37s
kubernetes-dashboard     kubernetes-dashboard-kong-5c7f96dd9b-fgxd9                        1/1   Terminating   15 (50m ago)       29d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper-7685fd8b77-4g7qc             0/1   Pending       0                  5m37s
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper-7685fd8b77-f8fpp             1/1   Terminating   0                  87d
kubernetes-dashboard     kubernetes-dashboard-web-5c9f966b98-7t7jd                         1/1   Terminating   0                  87d
monitoring               alertmanager-monitoring-kube-prometheus-alertmanager-0            2/2   Terminating   0                  19d
monitoring               bgpalerter-789f984488-jpkvh                                       1/1   Terminating   0                  6d4h
monitoring               bgpalerter-789f984488-w9nx8                                       0/1   Pending       0                  5m36s
monitoring               monitoring-grafana-b54c68dbb-7jfds                                0/3   Pending       0                  5m33s
monitoring               monitoring-grafana-b54c68dbb-khbn6                                3/3   Terminating   4 (32m ago)        41d
monitoring               monitoring-grafana-b54c68dbb-vg8lv                                0/3   Pending       0                  5m24s
monitoring               monitoring-grafana-b54c68dbb-zxvjx                                3/3   Terminating   0                  6d3h
monitoring               monitoring-kube-prometheus-operator-67d8d4c647-5955s              1/1   Terminating   40 (51m ago)       30d
monitoring               monitoring-kube-state-metrics-75f9fff55b-6cc8x                    1/1   Terminating   7 (7d23h ago)      116d
monitoring               prometheus-monitoring-kube-prometheus-prometheus-0                3/3   Terminating   15 (24h ago)       30d
monitoring               thanos-compactor-0                                                1/1   Terminating   0                  29d
monitoring               thanos-query-64dfd687dd-9rkgd                                     1/1   Terminating   0                  87d
monitoring               thanos-query-64dfd687dd-gz5p8                                     0/1   Pending       0                  5m23s
monitoring               thanos-query-64dfd687dd-r6xnk                                     0/1   Pending       0                  5m37s
monitoring               thanos-query-64dfd687dd-xv9cv                                     1/1   Terminating   0                  29d
monitoring               thanos-store-0                                                    1/1   Terminating   0                  29d
monitoring               thanos-store-1                                                    1/1   Terminating   0                  50d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner-84888b4956jjmld   1/1   Terminating   54 (22h ago)       29d
pihole                   pihole-fb8b7b6df-l5mcx                                            0/1   Pending       0                  5m39s
pihole                   pihole-fb8b7b6df-xc84w                                            1/1   Terminating   1 (8d ago)         87d
seaweedfs                seaweedfs-filer-0                                                 1/1   Terminating   0                  5d
seaweedfs                seaweedfs-filer-1                                                 1/1   Terminating   3 (22h ago)        5d
seaweedfs                seaweedfs-filer-sync-f7489458c-fjr68                              1/1   Terminating   0                  6d3h
seaweedfs                seaweedfs-filer-sync-f7489458c-tgvcj                              0/1   Pending       0                  5m21s
seaweedfs                seaweedfs-master-0                                                1/1   Terminating   0                  5d
seaweedfs                seaweedfs-master-1                                                1/1   Terminating   0                  5d
seaweedfs                seaweedfs-master-2                                                1/1   Terminating   0                  5d
seaweedfs                seaweedfs-volume-0                                                1/1   Terminating   0                  5d
seaweedfs                seaweedfs-volume-1                                                1/1   Terminating   0                  5d
synology-csi             synology-csi-controller-0                                         4/4   Terminating   0                  131d
velero                   velero-ui-687565868b-57tld                                        0/1   Pending       0                  5m37s
velero                   velero-ui-687565868b-dsgsb                                        1/1   Terminating   2 (8d ago)         87d
well-known               well-known-7b9498f5f5-57cjq                                       1/1   Terminating   0                  87d
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  0/1     1            0           253d
argocd                   argocd-notifications-controller                   1/1     1            1           144d
argocd                   argocd-redis                                      1/1     1            1           253d
argocd                   argocd-repo-server                                0/2     2            0           253d
argocd                   argocd-server                                     0/2     2            0           253d
awx                      awx-operator-controller-manager                   1/1     1            1           274d
awx                      my-awx-task                                       0/1     1            0           274d
awx                      my-awx-web                                        1/1     1            1           274d
bentopdf                 bentopdf                                          0/1     1            0           249d
cert-manager             cert-manager                                      0/1     1            0           248d
cert-manager             cert-manager-cainjector                           1/1     1            1           248d
cert-manager             cert-manager-webhook                              1/1     1            1           248d
echo-server              echo-server                                       1/1     1            1           143d
external-secrets         external-secrets                                  0/1     1            0           249d
external-secrets         external-secrets-cert-controller                  1/1     1            1           249d
external-secrets         external-secrets-webhook                          1/1     1            1           249d
gatus                    gatus                                             1/1     1            1           232d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           254d
ingress-nginx            ingress-nginx-controller                          0/2     2            0           273d
kube-system              cilium-operator                                   1/1     1            1           250d
kube-system              clustermesh-apiserver                             1/1     1            1           242d
kube-system              coredns                                           1/2     2            1           275d
kube-system              hubble-relay                                      1/1     1            1           250d
kube-system              hubble-ui                                         1/1     1            1           250d
kube-system              metrics-server                                    1/1     1            1           274d
kube-system              tetragon-operator                                 0/1     1            0           229d
kubernetes-dashboard     kubernetes-dashboard-api                          0/1     1            0           236d
kubernetes-dashboard     kubernetes-dashboard-auth                         0/1     1            0           236d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           236d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              0/1     1            0           236d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           236d
monitoring               bgpalerter                                        0/1     1            0           234d
monitoring               monitoring-grafana                                0/2     2            0           116d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           116d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           116d
monitoring               snmp-exporter                                     1/1     1            1           236d
monitoring               thanos-query                                      0/2     2            0           237d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           273d
pihole                   pihole                                            0/1     1            0           249d
seaweedfs                seaweedfs-filer-sync                              0/1     1            0           237d
velero                   velero                                            1/1     1            1           253d
velero                   velero-ui                                         0/1     1            0           253d
well-known               well-known                                        1/1     1            1           231d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          0/1     253d
awx            my-awx-postgres-15                                     0/1     274d
cilium-spire   spire-server                                           0/1     250d
logging        loki                                                   1/1     229d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   1/2     116d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       1/2     116d
monitoring     thanos-compactor                                       0/1     237d
monitoring     thanos-store                                           0/2     237d
seaweedfs      seaweedfs-filer                                        0/2     238d
seaweedfs      seaweedfs-master                                       0/3     238d
seaweedfs      seaweedfs-volume                                       0/2     6d11h
synology-csi   synology-csi-controller                                0/1     251d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   273d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               242d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 250d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                248d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 250d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 250d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   253d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        252d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        249d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        143d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   232d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        237d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        236d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        241d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        252d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        236d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        237d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        254d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        238d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        238d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        253d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   231d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 274d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 251d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 250d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 232d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 229d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 251d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 251d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 237d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 237d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 237d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 116d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 251d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 251d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 254d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 238d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 238d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 238d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 238d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 238d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 238d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 238d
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
monitoring          	monitoring            	23      	2026-08-06 02:48:50.032708747 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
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
daily-backup    Enabled   0 2 * * *   60m          253d   false
weekly-backup   Enabled   0 3 * * 0   4d           253d   false
```

## Warning Events (Recent)
```
NAMESPACE                LAST SEEN   TYPE      REASON              OBJECT                                                                MESSAGE
pihole                   5m42s       Warning   FailedScheduling    pod/pihole-fb8b7b6df-l5mcx                                            0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
kube-system              5m25s       Warning   FailedScheduling    pod/tetragon-operator-f674b87f4-xdwhj                                 0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
argocd                   13s         Warning   FailedScheduling    pod/argocd-applicationset-controller-db66f5cb8-lmhs9                  0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
velero                   5m25s       Warning   FailedScheduling    pod/velero-ui-687565868b-57tld                                        0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
velero                   5m40s       Warning   FailedScheduling    pod/velero-ui-687565868b-57tld                                        0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
monitoring               5m25s       Warning   FailedScheduling    pod/monitoring-grafana-b54c68dbb-vg8lv                                0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
argocd                   5m40s       Warning   FailedScheduling    pod/argocd-repo-server-7dfc645f84-84ld8                               0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
argocd                   5m25s       Warning   FailedScheduling    pod/argocd-repo-server-7dfc645f84-84ld8                               0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
monitoring               5m28s       Warning   FailedScheduling    pod/monitoring-grafana-b54c68dbb-vg8lv                                0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
argocd                   5m25s       Warning   FailedScheduling    pod/argocd-repo-server-7dfc645f84-q6mbm                               0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
argocd                   13s         Warning   FailedScheduling    pod/argocd-repo-server-7dfc645f84-q6mbm                               0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
monitoring               5m40s       Warning   FailedScheduling    pod/bgpalerter-789f984488-w9nx8                                       0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
kube-system              5m27s       Warning   FailedScheduling    pod/metrics-server-56fb9549f4-8zwbz                                   0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s).
monitoring               5m25s       Warning   FailedScheduling    pod/monitoring-grafana-b54c68dbb-7jfds                                0/7 nodes are available: 1 Insufficient memory, 6 node(s) had untolerated taint(s). no new claims to deallocate, preemption: 0/7 nodes are available: 1 No preemption victims found for incoming pod, 6 Preemption is not helpful for scheduling.
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
