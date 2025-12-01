# K8s Cluster Snapshot

**Date:** 2025-12-01 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 2.0.0

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 104 |
| Services | 61 |
| PVCs | 11 |
| Helm Releases | 11 |

## Nodes
```
NAME                 STATUS   ROLES           AGE   VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION      CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   27d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   25d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.11-4-pve       containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   27d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-node01    Ready    worker          26d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node02    Ready    worker          26d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node03    Ready    worker          26d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node04    Ready    worker          26d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           5d8h
argocd                   argocd-redis                                      1/1     1            1           5d8h
argocd                   argocd-repo-server                                2/2     2            2           5d8h
argocd                   argocd-server                                     2/2     2            2           5d8h
awx                      awx-operator-controller-manager                   1/1     1            1           26d
awx                      my-awx-task                                       1/1     1            1           26d
awx                      my-awx-web                                        1/1     1            1           26d
bentopdf                 bentopdf                                          1/1     1            1           36h
cert-manager             cert-manager                                      1/1     1            1           7h46m
cert-manager             cert-manager-cainjector                           1/1     1            1           7h46m
cert-manager             cert-manager-webhook                              1/1     1            1           7h46m
external-secrets         external-secrets                                  1/1     1            1           31h
external-secrets         external-secrets-cert-controller                  1/1     1            1           31h
external-secrets         external-secrets-webhook                          1/1     1            1           31h
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           6d13h
ingress-nginx            ingress-nginx-controller                          2/2     2            2           25d
kube-system              cilium-operator                                   1/1     1            1           2d13h
kube-system              coredns                                           2/2     2            2           27d
kube-system              hubble-relay                                      1/1     1            1           2d13h
kube-system              hubble-ui                                         1/1     1            1           2d13h
kube-system              metrics-server                                    1/1     1            1           26d
kubernetes-dashboard     dashboard-metrics-scraper                         1/1     1            1           25d
kubernetes-dashboard     kubernetes-dashboard                              1/1     1            1           25d
minio                    minio                                             1/1     1            1           6d1h
monitoring               monitoring-grafana                                2/2     2            2           3d7h
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           25d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           25d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           25d
pihole                   pihole                                            1/1     1            1           33h
velero                   velero                                            1/1     1            1           5d7h
velero                   velero-ui                                         1/1     1            1           5d7h
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     5d8h
awx            my-awx-postgres-15                                     1/1     26d
cilium-spire   spire-server                                           1/1     2d3h
logging        loki                                                   1/1     12h
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     3d7h
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     3d8h
synology-csi   synology-csi-controller                                1/1     3d10h
```

## Services (NodePort)
```
NAMESPACE              NAME                                    TYPE       CLUSTER-IP       EXTERNAL-IP   PORT(S)                         AGE
argocd                 argocd-server                           NodePort   10.97.64.236     <none>        80:30080/TCP,443:30085/TCP      5d8h
awx                    my-awx-service                          NodePort   10.108.112.207   <none>        80:30994/TCP                    26d
kubernetes-dashboard   kubernetes-dashboard                    NodePort   10.98.175.139    <none>        443:32321/TCP                   25d
minio                  minio-api                               NodePort   10.101.113.218   <none>        9000:30011/TCP                  6d1h
minio                  minio-console                           NodePort   10.110.239.239   <none>        9001:30010/TCP                  6d1h
monitoring             monitoring-grafana                      NodePort   10.98.185.238    <none>        80:30000/TCP                    25d
monitoring             monitoring-kube-prometheus-prometheus   NodePort   10.101.216.87    <none>        9090:30090/TCP,8080:32012/TCP   25d
pihole                 pihole-web                              NodePort   10.103.135.132   <none>        80:30666/TCP                    6d22h
velero                 velero-ui                               NodePort   10.108.96.16     <none>        3000:30012/TCP                  5d7h
```

## Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                          ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net     10.0.X.X   80, 443   5d8h
awx                    awx                    nginx   awx.example.net        10.0.X.X   80        4d3h
bentopdf               bentopdf               nginx   bentopdf.example.net   10.0.X.X   80        36h
kube-system            hubble-ui              nginx   hubble.example.net     10.0.X.X   80, 443   2d12h
kubernetes-dashboard   kubernetes-dashboard   nginx   k8s.example.net        10.0.X.X   80        4d3h
minio                  minio-console          nginx   minio.example.net      10.0.X.X   80        6d1h
monitoring             grafana                nginx   grafana.example.net    10.0.X.X   80        4d3h
pihole                 pihole-ingress         nginx   pihole.example.net     10.0.X.X   80        6d22h
velero                 velero-ui              nginx   velero.example.net     10.0.X.X   80        5d7h
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 26d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 3d6h
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 2d3h
logging        storage-loki-0                                                                                                   Bound    pvc-ead084c7-26e8-459a-99f8-93ffb62b82e9   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 12h
minio          minio-data-csi                                                                                                   Bound    pvc-7ed8ddf6-ff5f-4a09-87b3-add99604e608   1Ti        RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 3d9h
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 3d7h
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 3d7h
monitoring     monitoring-grafana                                                                                               Bound    pvc-55805781-0f58-4d80-9074-a62cec165932   20Gi       RWO            nfs-client                                <unset>                 3d7h
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 3d8h
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 3d8h
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 6d22h
```

## Helm Releases
```
NAME            	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd          	argocd                	3       	2025-11-29 02:18:52.98547378 +0000 UTC 	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager    	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium          	kube-system           	4       	2025-11-29 02:18:27.455069627 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets	external-secrets      	1       	2025-11-29 19:53:58.182715236 +0000 UTC	deployed	external-secrets-0.12.1               	v0.12.1    
ingress-nginx   	ingress-nginx         	6       	2025-11-30 20:29:39.171185711 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent       	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
loki            	logging               	2       	2025-12-01 01:16:24.090060483 +0000 UTC	deployed	loki-6.46.0                           	3.5.7      
monitoring      	monitoring            	16      	2025-11-30 15:14:31.480625864 +0000 UTC	deployed	kube-prometheus-stack-79.9.0          	v0.86.2    
nfs-provisioner 	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail        	logging               	4       	2025-12-01 01:45:36.092885959 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
synology-csi    	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
```

## Velero Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE    PAUSED
daily-backup    Enabled   0 2 * * *   60m          5d7h   
weekly-backup   Enabled   0 3 * * 0   23h          5d7h   
```

## Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON      OBJECT                                  MESSAGE
kube-system   7m          Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Liveness probe failed: HTTP probe failed with statuscode: 500
kube-system   3m7s        Warning   Unhealthy   pod/kube-apiserver-nlk8s-ctrl01   Readiness probe failed: HTTP probe failed with statuscode: 500
```

---
*Generated by k8s-cluster-snapshot.sh v2.0.0*
