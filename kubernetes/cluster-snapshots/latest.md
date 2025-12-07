# K8s Cluster Snapshot

**Date:** 2025-12-07 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: ✅ HEALTHY

| Check | Status |
|-------|--------|
| Unhealthy Pods | 0 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 7 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 9 (3 ctrl, 6 workers) |
| Pods | 113 |
| Services | 63 |
| PVCs | 11 |
| Helm Releases | 11 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 3 |
| External Secrets | 12 |
| Certificates | 1 |

## Nodes
```
NAME                 STATUS   ROLES           AGE   VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION      CONTAINER-RUNTIME
chzrh01k8s-node01    Ready    worker          23h   v1.34.2   10.255.2.11     <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-ctrl01   Ready    control-plane   33d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   31d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.2-2-pve        containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   33d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-node01    Ready    worker          32d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node02    Ready    worker          32d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node03    Ready    worker          32d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node04    Ready    worker          32d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
notrf01k8s-node01    Ready    worker          24h   v1.34.2   10.255.3.11     <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
```

## Unhealthy Pods
```
None - all pods healthy!
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           11d
argocd                   argocd-redis                                      1/1     1            1           11d
argocd                   argocd-repo-server                                2/2     2            2           11d
argocd                   argocd-server                                     2/2     2            2           11d
awx                      awx-operator-controller-manager                   1/1     1            1           32d
awx                      my-awx-task                                       1/1     1            1           32d
awx                      my-awx-web                                        1/1     1            1           32d
bentopdf                 bentopdf                                          1/1     1            1           7d12h
cert-manager             cert-manager                                      1/1     1            1           6d7h
cert-manager             cert-manager-cainjector                           1/1     1            1           6d7h
cert-manager             cert-manager-webhook                              1/1     1            1           6d7h
external-secrets         external-secrets                                  1/1     1            1           7d7h
external-secrets         external-secrets-cert-controller                  1/1     1            1           7d7h
external-secrets         external-secrets-webhook                          1/1     1            1           7d7h
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           12d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           31d
kube-system              cilium-operator                                   1/1     1            1           8d
kube-system              clustermesh-apiserver                             1/1     1            1           32m
kube-system              coredns                                           2/2     2            2           33d
kube-system              hubble-relay                                      1/1     1            1           8d
kube-system              hubble-ui                                         1/1     1            1           8d
kube-system              metrics-server                                    1/1     1            1           32d
kubernetes-dashboard     dashboard-metrics-scraper                         1/1     1            1           31d
kubernetes-dashboard     kubernetes-dashboard                              1/1     1            1           31d
minio                    minio                                             1/1     1            1           12d
monitoring               monitoring-grafana                                2/2     2            2           9d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           31d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           31d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           31d
pihole                   pihole                                            1/1     1            1           7d9h
velero                   velero                                            1/1     1            1           11d
velero                   velero-ui                                         1/1     1            1           11d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     11d
awx            my-awx-postgres-15                                     1/1     32d
cilium-spire   spire-server                                           1/1     8d
logging        loki                                                   1/1     6d12h
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     9d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     9d
synology-csi   synology-csi-controller                                1/1     9d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   31d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               32m
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 8d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                6d1h
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 8d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 8d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                          ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net     10.0.X.X   80, 443   11d
awx                    awx                    nginx   awx.example.net        10.0.X.X   80        10d
bentopdf               bentopdf               nginx   bentopdf.example.net   10.0.X.X   80        7d12h
kube-system            hubble-ui              nginx   hubble.example.net     10.0.X.X   80, 443   8d
kubernetes-dashboard   kubernetes-dashboard   nginx   k8s.example.net        10.0.X.X   80        10d
minio                  minio-console          nginx   minio.example.net      10.0.X.X   80        12d
monitoring             grafana                nginx   grafana.example.net    10.0.X.X   80        10d
pihole                 pihole-ingress         nginx   pihole.example.net     10.0.X.X   80        12d
velero                 velero-ui              nginx   velero.example.net     10.0.X.X   80        11d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 32d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 9d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 8d
logging        storage-loki-0                                                                                                   Bound    pvc-ead084c7-26e8-459a-99f8-93ffb62b82e9   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 6d12h
minio          minio-data-csi                                                                                                   Bound    pvc-7ed8ddf6-ff5f-4a09-87b3-add99604e608   1Ti        RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 9d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 9d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 9d
monitoring     monitoring-grafana                                                                                               Bound    pvc-55805781-0f58-4d80-9074-a62cec165932   20Gi       RWO            nfs-client                                <unset>                 9d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 9d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 9d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 12d
```

## Helm Releases
```
NAME            	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd          	argocd                	3       	2025-11-29 02:18:52.98547378 +0000 UTC 	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager    	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium          	kube-system           	13      	2025-12-07 02:28:22.128086556 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets	external-secrets      	1       	2025-11-29 19:53:58.182715236 +0000 UTC	deployed	external-secrets-0.12.1               	v0.12.1    
ingress-nginx   	ingress-nginx         	6       	2025-11-30 20:29:39.171185711 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent       	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
loki            	logging               	2       	2025-12-01 01:16:24.090060483 +0000 UTC	deployed	loki-6.46.0                           	3.5.7      
monitoring      	monitoring            	17      	2025-12-01 21:21:45.662633308 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner 	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail        	logging               	4       	2025-12-01 01:45:36.092885959 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
synology-csi    	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
```

## ArgoCD Applications
```
NAMESPACE   NAME       SYNC STATUS   HEALTH STATUS
argocd      bentopdf   Synced        Healthy
argocd      pihole     Synced        Healthy
argocd      velero     Synced        Healthy
```

## Velero Schedules
```
NAME            STATUS    SCHEDULE    LASTBACKUP   AGE   PAUSED
daily-backup    Enabled   0 2 * * *   60m          11d   
weekly-backup   Enabled   0 3 * * 0   5s           11d   
```

## Warning Events (Recent)
```
NAMESPACE      LAST SEEN   TYPE      REASON             OBJECT                                       MESSAGE
kube-system    32m         Warning   DNSConfigForming   pod/cilium-envoy-4vcbt                       Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
kube-system    32m         Warning   FailedMount        pod/clustermesh-apiserver-6bd685b5d9-85grz   MountVolume.SetUp failed for volume "etcd-admin-client" : secret "clustermesh-apiserver-admin-cert" not found
kube-system    32m         Warning   FailedMount        pod/clustermesh-apiserver-6bd685b5d9-85grz   MountVolume.SetUp failed for volume "etcd-server-secrets" : secret "clustermesh-apiserver-server-cert" not found
kube-system    32m         Warning   Unhealthy          pod/clustermesh-apiserver-6bd685b5d9-85grz   Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system    3m38s       Warning   DNSConfigForming   pod/cilium-kh6f8                             Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
kube-system    97s         Warning   DNSConfigForming   pod/cilium-envoy-6ws74                       Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
synology-csi   75s         Warning   DNSConfigForming   pod/synology-csi-node-n4rjm                  Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
