# K8s Cluster Snapshot

**Date:** 2025-12-13 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: ✅ HEALTHY

| Check | Status |
|-------|--------|
| Unhealthy Pods | 0 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 9 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.34.2 |
| Nodes | 8 (3 ctrl, 5 workers) |
| Pods | 138 |
| Services | 79 |
| PVCs | 20 |
| Helm Releases | 13 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 3 |
| External Secrets | 13 |
| Certificates | 1 |

## Nodes
```
NAME                 STATUS   ROLES           AGE   VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION      CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   39d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   37d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.17.2-2-pve        containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   39d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.14.0-36-generic   containerd://2.1.5
nlk8s-node01    Ready    worker          38d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node02    Ready    worker          38d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node03    Ready    worker          38d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
nlk8s-node04    Ready    worker          38d   v1.34.2   10.0.X.X   <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
notrf01k8s-node01    Ready    worker          7d    v1.34.2   10.255.3.11     <none>        Ubuntu 24.04.3 LTS   6.8.0-88-generic    containerd://2.1.5
```

## Unhealthy Pods
```
None - all pods healthy!
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           17d
argocd                   argocd-redis                                      1/1     1            1           17d
argocd                   argocd-repo-server                                2/2     2            2           17d
argocd                   argocd-server                                     2/2     2            2           17d
awx                      awx-operator-controller-manager                   1/1     1            1           38d
awx                      my-awx-task                                       1/1     1            1           38d
awx                      my-awx-web                                        1/1     1            1           38d
bentopdf                 bentopdf                                          1/1     1            1           13d
cert-manager             cert-manager                                      1/1     1            1           12d
cert-manager             cert-manager-cainjector                           1/1     1            1           12d
cert-manager             cert-manager-webhook                              1/1     1            1           12d
external-secrets         external-secrets                                  1/1     1            1           13d
external-secrets         external-secrets-cert-controller                  1/1     1            1           13d
external-secrets         external-secrets-webhook                          1/1     1            1           13d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           18d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           37d
kube-system              cilium-operator                                   1/1     1            1           14d
kube-system              clustermesh-apiserver                             1/1     1            1           6d
kube-system              coredns                                           2/2     2            2           39d
kube-system              hubble-relay                                      1/1     1            1           14d
kube-system              hubble-ui                                         1/1     1            1           14d
kube-system              metrics-server                                    1/1     1            1           38d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           15h
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           15h
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           15h
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           15h
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           15h
monitoring               monitoring-grafana                                2/2     2            2           15d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           37d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           37d
monitoring               snmp-exporter                                     1/1     1            1           7h2m
monitoring               thanos-query                                      2/2     2            2           27h
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           37d
pihole                   pihole                                            1/1     1            1           13d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           34h
velero                   velero                                            1/1     1            1           17d
velero                   velero-ui                                         1/1     1            1           17d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     17d
awx            my-awx-postgres-15                                     1/1     38d
cilium-spire   spire-server                                           1/1     14d
logging        loki                                                   1/1     12d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     15d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     15d
monitoring     thanos-compactor                                       1/1     27h
monitoring     thanos-store                                           2/2     27h
seaweedfs      seaweedfs-filer                                        2/2     2d4h
seaweedfs      seaweedfs-master                                       3/3     2d4h
seaweedfs      seaweedfs-volume                                       2/2     2d4h
synology-csi   synology-csi-controller                                1/1     15d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   37d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               6d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 14d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                12d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 14d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 14d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                               ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net          10.0.X.X   80, 443   17d
awx                    awx                    nginx    awx.example.net             10.0.X.X   80        16d
bentopdf               bentopdf               nginx    bentopdf.example.net        10.0.X.X   80        13d
kube-system            hubble-ui              nginx    nl-hubble.example.net       10.0.X.X   80        26h
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net          10.0.X.X   80        15h
monitoring             goldpinger             nginx    goldpinger.example.net      10.0.X.X   80        5d3h
monitoring             grafana                nginx    grafana.example.net         10.0.X.X   80        16d
monitoring             prometheus             nginx    nl-prometheus.example.net   10.0.X.X   80        5h52m
monitoring             thanos-query           nginx    nl-thanos.example.net       10.0.X.X   80        27h
pihole                 pihole-ingress         nginx    pihole.example.net          10.0.X.X   80        18d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net    10.0.X.X   80        2d3h
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net           10.0.X.X   80        2d3h
velero                 velero-ui              nginx    velero.example.net          10.0.X.X   80        17d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 38d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 15d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 14d
logging        storage-loki-0                                                                                                   Bound    pvc-ead084c7-26e8-459a-99f8-93ffb62b82e9   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 12d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 15d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 15d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   50Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 27h
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 27h
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 26h
monitoring     monitoring-grafana                                                                                               Bound    pvc-55805781-0f58-4d80-9074-a62cec165932   20Gi       RWO            nfs-client                                <unset>                 15d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 15d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 15d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 18d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 2d4h
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 2d4h
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 2d4h
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 2d4h
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 2d4h
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   500Gi      RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 2d4h
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   500Gi      RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 2d4h
```

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	3       	2025-11-29 02:18:52.98547378 +0000 UTC 	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	3       	2025-11-30 21:22:09.520251302 +0000 UTC	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	20      	2025-12-12 16:06:57.516153767 +0000 UTC	deployed	cilium-1.18.4                         	1.18.4     
external-secrets    	external-secrets      	1       	2025-11-29 19:53:58.182715236 +0000 UTC	deployed	external-secrets-0.12.1               	v0.12.1    
ingress-nginx       	ingress-nginx         	6       	2025-11-30 20:29:39.171185711 +0000 UTC	deployed	ingress-nginx-4.14.0                  	1.14.0     
k8s-agent           	gitlab-agent-k8s-agent	6       	2025-11-29 02:18:29.271243252 +0000 UTC	deployed	gitlab-agent-2.21.1                   	v18.6.1    
kubernetes-dashboard	kubernetes-dashboard  	1       	2025-12-12 11:22:00.351838712 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
loki                	logging               	5       	2025-12-11 21:14:28.613285343 +0000 UTC	deployed	loki-6.46.0                           	3.5.7      
monitoring          	monitoring            	22      	2025-12-12 20:41:08.664039333 +0000 UTC	deployed	kube-prometheus-stack-79.10.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	8       	2025-11-29 02:18:25.900770326 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	4       	2025-12-01 01:45:36.092885959 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
seaweedfs           	seaweedfs             	1       	2025-12-11 00:12:58.814719121 +0000 UTC	deployed	seaweedfs-4.0.401                     	4.01       
synology-csi        	synology-csi          	2       	2025-11-29 02:18:25.854988376 +0000 UTC	deployed	synology-csi-0.10.1                   	v1.2.0     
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
daily-backup    Enabled   0 2 * * *   60m          17d   
weekly-backup   Enabled   0 3 * * 0   6d           17d   
```

## Warning Events (Recent)
```
NAMESPACE      LAST SEEN   TYPE      REASON             OBJECT                                  MESSAGE
cilium-spire   53m         Warning   NodeNotReady       pod/spire-agent-zkhs6                   Node is not ready
kube-system    53m         Warning   NodeNotReady       pod/cilium-envoy-6ws74                  Node is not ready
kube-system    53m         Warning   NodeNotReady       pod/cilium-rhcsd                        Node is not ready
monitoring     53m         Warning   NodeNotReady       pod/goldpinger-plxgm                    Node is not ready
synology-csi   53m         Warning   NodeNotReady       pod/synology-csi-node-n4rjm             Node is not ready
kube-system    10m         Warning   Unhealthy          pod/kube-apiserver-nlk8s-ctrl01   Readiness probe failed: HTTP probe failed with statuscode: 500
kube-system    5m6s        Warning   DNSConfigForming   pod/cilium-rhcsd                        Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
kube-system    2m24s       Warning   DNSConfigForming   pod/cilium-envoy-6ws74                  Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
synology-csi   108s        Warning   DNSConfigForming   pod/synology-csi-node-n4rjm             Nameserver limits were exceeded, some nameservers have been omitted, the applied nameserver line is: 1.1.1.1 1.0.0.1 1.1.1.1
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
