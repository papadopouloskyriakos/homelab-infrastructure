# K8s Cluster Snapshot

**Date:** 2025-11-28 16:20:52 UTC | **Host:** nlk8s-ctrl01 | **Version:** 2.0.0

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 78 |
| Services | 40 |
| PVCs | 9 |
| Helm Releases | 7 |

## Nodes
```
NAME                 STATUS   ROLES           AGE   VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION      CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   24d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   22d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.11-4-pve       containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   24d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-node01    Ready    worker          24d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node02    Ready    worker          24d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node03    Ready    worker          24d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node04    Ready    worker          24d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           2d21h
argocd                   argocd-redis                                      1/1     1            1           2d21h
argocd                   argocd-repo-server                                1/1     1            1           2d21h
argocd                   argocd-server                                     1/1     1            1           2d21h
awx                      awx-operator-controller-manager                   1/1     1            1           24d
awx                      my-awx-task                                       1/1     1            1           23d
awx                      my-awx-web                                        1/1     1            1           23d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           4d3h
ingress-nginx            ingress-nginx-controller                          2/2     2            2           22d
kube-system              cilium-operator                                   1/1     1            1           156m
kube-system              coredns                                           2/2     2            2           24d
kube-system              hubble-relay                                      1/1     1            1           156m
kube-system              hubble-ui                                         1/1     1            1           156m
kube-system              metrics-server                                    1/1     1            1           24d
kubernetes-dashboard     dashboard-metrics-scraper                         1/1     1            1           22d
kubernetes-dashboard     kubernetes-dashboard                              1/1     1            1           22d
minio                    minio                                             1/1     1            1           3d14h
monitoring               monitoring-grafana                                1/1     1            1           20h
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           22d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           22d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           22d
pihole                   pihole                                            1/1     1            1           4d11h
velero                   velero                                            1/1     1            1           2d20h
velero                   velero-ui                                         1/1     1            1           2d20h
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     2d21h
awx            my-awx-postgres-15                                     1/1     23d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     21h
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     21h
synology-csi   synology-csi-controller                                1/1     23h
```

## Services (NodePort)
```
NAMESPACE              NAME                                    TYPE       CLUSTER-IP       EXTERNAL-IP   PORT(S)                         AGE
argocd                 argocd-server                           NodePort   10.97.64.236     <none>        80:30080/TCP,443:30085/TCP      2d21h
awx                    my-awx-service                          NodePort   10.108.112.207   <none>        80:30994/TCP                    23d
kubernetes-dashboard   kubernetes-dashboard                    NodePort   10.98.175.139    <none>        443:32321/TCP                   22d
minio                  minio-api                               NodePort   10.101.113.218   <none>        9000:30011/TCP                  3d15h
minio                  minio-console                           NodePort   10.110.239.239   <none>        9001:30010/TCP                  3d15h
monitoring             monitoring-grafana                      NodePort   10.98.185.238    <none>        80:30000/TCP                    22d
monitoring             monitoring-kube-prometheus-prometheus   NodePort   10.101.216.87    <none>        9090:30090/TCP,8080:32012/TCP   22d
pihole                 pihole-web                              NodePort   10.103.135.132   <none>        80:30666/TCP                    4d11h
velero                 velero-ui                               NodePort   10.108.96.16     <none>        3000:30012/TCP                  2d20h
```

## Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                         ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net    10.0.X.X   80, 443   2d21h
awx                    awx                    nginx   awx.example.net       10.0.X.X   80        40h
kube-system            hubble-ui              nginx   hubble.example.net    10.0.X.X   80, 443   120m
kubernetes-dashboard   kubernetes-dashboard   nginx   k8s.example.net       10.0.X.X   80        40h
minio                  minio-console          nginx   minio.example.net     10.0.X.X   80        3d15h
monitoring             grafana                nginx   grafana.example.net   10.0.X.X   80        40h
pihole                 pihole-ingress         nginx   pihole.example.net    10.0.X.X   80        4d11h
velero                 velero-ui              nginx   velero.example.net    10.0.X.X   80        2d20h
```

## PVCs
```
NAMESPACE    NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx          my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 24d
awx          postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 20h
minio        minio-data-csi                                                                                                   Bound    pvc-7ed8ddf6-ff5f-4a09-87b3-add99604e608   100Gi      RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 22h
monitoring   alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 21h
monitoring   alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 21h
monitoring   monitoring-grafana                                                                                               Bound    pvc-55805781-0f58-4d80-9074-a62cec165932   20Gi       RWO            nfs-client                                <unset>                 20h
monitoring   prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 21h
monitoring   prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 21h
pihole       pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 4d11h
```

## Helm Releases
```
NAME           	NAMESPACE             	REVISION	UPDATED                                  	STATUS  	CHART                                 	APP VERSION
argocd         	argocd                	2       	2025-11-27 15:23:29.747206572 +0000 UTC  	deployed	argo-cd-7.7.10                        	v2.13.2    
cilium         	kube-system           	1       	2025-11-28 14:44:43.227573697 +0100 +0100	deployed	cilium-1.18.2                         	1.18.2     
ingress-nginx  	ingress-nginx         	4       	2025-11-27 15:23:18.307205404 +0000 UTC  	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent      	gitlab-agent-k8s-agent	4       	2025-11-27 15:23:18.134635564 +0000 UTC  	deployed	gitlab-agent-2.21.0                   	v18.6.0    
monitoring     	monitoring            	12      	2025-11-27 19:27:16.570906615 +0000 UTC  	deployed	kube-prometheus-stack-79.7.1          	v0.86.2    
nfs-provisioner	nfs-provisioner       	7       	2025-11-27 15:23:18.331956357 +0000 UTC  	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
synology-csi   	synology-csi          	1       	2025-11-27 16:49:44.770922971 +0000 UTC  	deployed	synology-csi-0.10.1                   	v1.2.0     
```

## Velero Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE     PAUSED
daily-backup    Enabled   0 2 * * *   4h36m        2d20h   
weekly-backup   Enabled   0 3 * * 0                2d20h   
```

## Warning Events
```
NAMESPACE     LAST SEEN   TYPE      REASON               OBJECT                                                       MESSAGE
monitoring    22m         Warning   FailedAttachVolume   pod/prometheus-monitoring-kube-prometheus-prometheus-1       Multi-Attach error for volume "pvc-29a9cde0-87a3-44c2-a736-847004b99a2e" Volume is already exclusively attached to one node and can't be attached to another
monitoring    22m         Warning   FailedAttachVolume   pod/prometheus-monitoring-kube-prometheus-prometheus-0       Multi-Attach error for volume "pvc-30059af5-533d-4b55-ad69-9484a5b33146" Volume is already exclusively attached to one node and can't be attached to another
monitoring    22m         Warning   Unhealthy            pod/alertmanager-monitoring-kube-prometheus-alertmanager-0   Readiness probe failed: Get "http://10.0.3.229:9093/-/ready": dial tcp 10.0.3.229:9093: connect: connection refused
monitoring    22m         Warning   FailedAttachVolume   pod/alertmanager-monitoring-kube-prometheus-alertmanager-0   Multi-Attach error for volume "pvc-3b708d56-3b79-49ea-a25e-826f93a27762" Volume is already exclusively attached to one node and can't be attached to another
monitoring    22m         Warning   FailedAttachVolume   pod/alertmanager-monitoring-kube-prometheus-alertmanager-1   Multi-Attach error for volume "pvc-43ae5296-9b04-4c14-9289-732302125f42" Volume is already exclusively attached to one node and can't be attached to another
monitoring    21m         Warning   Unhealthy            pod/prometheus-monitoring-kube-prometheus-prometheus-1       Readiness probe failed: Get "http://10.0.2.81:9090/-/ready": dial tcp 10.0.2.81:9090: connect: connection refused
monitoring    21m         Warning   Unhealthy            pod/prometheus-monitoring-kube-prometheus-prometheus-0       Readiness probe failed: HTTP probe failed with statuscode: 503
monitoring    21m         Warning   FailedAttachVolume   pod/prometheus-monitoring-kube-prometheus-prometheus-0       Multi-Attach error for volume "pvc-30059af5-533d-4b55-ad69-9484a5b33146" Volume is already exclusively attached to one node and can't be attached to another
monitoring    21m         Warning   FailedAttachVolume   pod/prometheus-monitoring-kube-prometheus-prometheus-1       Multi-Attach error for volume "pvc-29a9cde0-87a3-44c2-a736-847004b99a2e" Volume is already exclusively attached to one node and can't be attached to another
```

---
*Generated by k8s-cluster-snapshot.sh v2.0.0*
