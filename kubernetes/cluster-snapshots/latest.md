# K8s Cluster Snapshot

**Date:** 2026-09-23 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 28 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 5010 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.36.3 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 198 |
| Services | 95 |
| PVCs | 23 |
| Helm Releases | 19 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 21 |
| Certificates | 22 |

## Nodes
```
NAME                 STATUS   ROLES           AGE    VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION             CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   323d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   321d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   6.17.13-3-pve (amd64)      containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   323d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node01    Ready    worker          322d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-31-generic (amd64)   containerd://2.1.5
nlk8s-node02    Ready    worker          322d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-30-generic (amd64)   containerd://2.1.5
nlk8s-node03    Ready    worker          322d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-30-generic (amd64)   containerd://2.1.5
nlk8s-node04    Ready    worker          322d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-31-generic (amd64)   containerd://2.1.5
```

## Unhealthy Pods
```
awx                      awx-pg-dump-29832735-9kk5w                                        0/1   Error              0                  46h
awx                      awx-pg-dump-29832735-fdmmq                                        0/1   Error              0                  46h
awx                      awx-pg-dump-29832735-jtdwq                                        0/1   Error              0                  46h
awx                      awx-pg-dump-29834175-7k7j8                                        0/1   Error              0                  22h
awx                      awx-pg-dump-29834175-h4bmp                                        0/1   Error              0                  22h
awx                      awx-pg-dump-29834175-hslcb                                        0/1   Error              0                  22h
kube-system              kube-proxy-qn8md                                                  0/1   CrashLoopBackOff   8292 (3m52s ago)   37d
monitoring               meshsat-status-heartbeat-29835484-jww2w                           0/1   Error              0                  56m
monitoring               meshsat-status-heartbeat-29835485-2jdg6                           0/1   Error              0                  55m
monitoring               meshsat-status-heartbeat-29835487-lfqkm                           0/1   Error              0                  53m
seaweedfs                seaweedfs-read-canary-29834663-kqljw                              0/1   Error              0                  14h
seaweedfs                seaweedfs-read-canary-29834663-krsdh                              0/1   Error              0                  14h
seaweedfs                seaweedfs-read-canary-29835023-q4g2h                              0/1   Error              0                  8h
seaweedfs                seaweedfs-read-canary-29835023-vqmn5                              0/1   Error              0                  8h
seaweedfs                seaweedfs-read-canary-29835383-8jlf5                              0/1   Error              0                  157m
seaweedfs                seaweedfs-read-canary-29835383-nfzbc                              0/1   Error              0                  157m
seaweedfs                seaweedfs-reconciler-29835377-dtmmn                               0/1   Error              0                  163m
seaweedfs                seaweedfs-reconciler-29835437-gxk6r                               0/1   Error              0                  103m
seaweedfs                seaweedfs-reconciler-29835497-mjt6z                               0/1   Error              0                  43m
velero                   awx-default-kopia-maintain-job-1790131609032-6pnxs                0/1   Error              0                  14m
velero                   awx-default-kopia-maintain-job-1790131909033-xjt99                0/1   Error              0                  9m3s
velero                   awx-default-kopia-maintain-job-1790132209034-hdh4r                0/1   Error              0                  4m3s
velero                   monitoring-default-kopia-maintain-job-1790131613076-cfr64         0/1   Error              0                  13m
velero                   monitoring-default-kopia-maintain-job-1790131913079-5x4xl         0/1   Error              0                  8m59s
velero                   monitoring-default-kopia-maintain-job-1790132213076-94lrg         0/1   Error              0                  3m59s
velero                   pihole-default-kopia-maintain-job-1790131617112-cl6vv             0/1   Error              0                  13m
velero                   pihole-default-kopia-maintain-job-1790131917118-xjqtn             0/1   Error              0                  8m55s
velero                   pihole-default-kopia-maintain-job-1790132217112-rrxcf             0/1   Error              0                  3m55s
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           301d
argocd                   argocd-notifications-controller                   1/1     1            1           192d
argocd                   argocd-redis                                      1/1     1            1           301d
argocd                   argocd-repo-server                                2/2     2            2           301d
argocd                   argocd-server                                     2/2     2            2           301d
awx                      awx-operator-controller-manager                   1/1     1            1           322d
awx                      my-awx-task                                       1/1     1            1           322d
awx                      my-awx-web                                        1/1     1            1           322d
bentopdf                 bentopdf                                          1/1     1            1           297d
cert-manager             cert-manager                                      1/1     1            1           296d
cert-manager             cert-manager-cainjector                           1/1     1            1           296d
cert-manager             cert-manager-webhook                              1/1     1            1           296d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           30d
echo-server              echo-server                                       1/1     1            1           191d
external-secrets         external-secrets                                  1/1     1            1           297d
external-secrets         external-secrets-cert-controller                  1/1     1            1           297d
external-secrets         external-secrets-webhook                          1/1     1            1           297d
gatus                    gatus                                             1/1     1            1           280d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           302d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           321d
kube-system              cilium-operator                                   1/1     1            1           298d
kube-system              clustermesh-apiserver                             1/1     1            1           290d
kube-system              coredns                                           2/2     2            2           323d
kube-system              hubble-relay                                      1/1     1            1           298d
kube-system              hubble-ui                                         1/1     1            1           298d
kube-system              metrics-server                                    1/1     1            1           7d13h
kube-system              tetragon-operator                                 1/1     1            1           277d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           284d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           284d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           284d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           284d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           284d
kyverno                  kyverno-admission-controller                      1/1     1            1           2d15h
kyverno                  kyverno-reports-controller                        1/1     1            1           2d15h
monitoring               bgpalerter                                        1/1     1            1           282d
monitoring               monitoring-grafana                                2/2     2            2           164d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           164d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           164d
monitoring               snmp-exporter                                     1/1     1            1           284d
monitoring               thanos-query                                      2/2     2            2           285d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           321d
pihole                   pihole                                            1/1     1            1           297d
reloader                 reloader-reloader                                 1/1     1            1           8d
seaweedfs                seaweedfs-filer-sync                              1/1     1            1           285d
velero                   velero                                            1/1     1            1           301d
velero                   velero-ui                                         1/1     1            1           301d
well-known               well-known                                        1/1     1            1           279d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     301d
awx            my-awx-postgres-15                                     1/1     322d
cilium-spire   spire-server                                           1/1     298d
logging        loki                                                   0/1     277d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     164d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     164d
monitoring     thanos-compactor                                       1/1     7d9h
monitoring     thanos-store                                           2/2     285d
seaweedfs      seaweedfs-filer                                        2/2     286d
seaweedfs      seaweedfs-master                                       3/3     286d
seaweedfs      seaweedfs-volume                                       2/2     54d
synology-csi   synology-csi-controller                                1/1     299d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   321d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               290d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 298d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                296d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 298d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 298d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS    HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx    argocd.example.net                              10.0.X.X   80, 443   301d
awx                    awx                    nginx    awx.example.net                                 10.0.X.X   80        300d
bentopdf               bentopdf               nginx    bentopdf.example.net                            10.0.X.X   80        297d
echo-server            echo-server            nginx    echo.example.net                                10.0.X.X   80        191d
gatus                  gatus                  nginx    nl-gatus.example.net                            10.0.X.X   80, 443   280d
kube-system            hubble-ui              nginx    nl-hubble.example.net                           10.0.X.X   80        285d
kubernetes-dashboard   kubernetes-dashboard   nginx    nl-k8s.example.net                              10.0.X.X   80        284d
monitoring             goldpinger             nginx    goldpinger.example.net                          10.0.X.X   80        289d
monitoring             grafana                nginx    grafana.example.net                             10.0.X.X   80        300d
monitoring             prometheus             nginx    nl-prometheus.example.net                       10.0.X.X   80        284d
monitoring             thanos-query           nginx    nl-thanos.example.net                           10.0.X.X   80        285d
pihole                 pihole-ingress         nginx    pihole.example.net                              10.0.X.X   80        302d
seaweedfs              seaweedfs-master       <none>   nl-seaweedfs.example.net                        10.0.X.X   80        286d
seaweedfs              seaweedfs-s3           <none>   nl-s3.example.net                               10.0.X.X   80        286d
velero                 velero-ui              nginx    velero.example.net                              10.0.X.X   80        301d
well-known             well-known             nginx    status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   279d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 322d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 299d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 298d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 280d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 277d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 299d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 299d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 285d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 285d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 285d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 164d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 299d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 299d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 302d
seaweedfs      data-filer-seaweedfs-filer-0                                                                                     Bound    pvc-e574729a-4132-468f-b4af-d88ce08468f0   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 286d
seaweedfs      data-filer-seaweedfs-filer-1                                                                                     Bound    pvc-42bee4bd-ab46-42be-8ccd-642ec74221ee   20Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 286d
seaweedfs      data-seaweedfs-seaweedfs-master-0                                                                                Bound    pvc-39f3167b-3e0e-42e3-a75d-72873e0a7bfd   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 286d
seaweedfs      data-seaweedfs-seaweedfs-master-1                                                                                Bound    pvc-4a8dfc7c-b16a-44b5-9cc4-333d0a1701a4   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 286d
seaweedfs      data-seaweedfs-seaweedfs-master-2                                                                                Bound    pvc-f0189cfc-c9df-4767-b6e5-8aa6b18c86e2   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 286d
seaweedfs      data-seaweedfs-volume-0                                                                                          Bound    pvc-07566600-8138-491c-81cc-91980c3e6439   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 286d
seaweedfs      data-seaweedfs-volume-1                                                                                          Bound    pvc-0aae4175-8eae-4b7b-bede-f4567046720c   1000Gi     RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 286d
seaweedfs      seaweedfs-filer-meta-1                                                                                           Bound    pvc-b3e80722-e28b-4906-a645-171727590129   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 29d
seaweedfs      seaweedfs-filer-meta-2                                                                                           Bound    pvc-2b2bd706-89a6-4a50-a197-29c1f5f8c22d   10Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 30d
```

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	10      	2026-08-22 21:03:45.885765007 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	4       	2026-08-16 20:22:17.02474649 +0000 UTC 	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	23      	2026-08-16 19:52:42.423404071 +0000 UTC	deployed	cilium-1.20.0                         	1.20.0     
cnpg                	cnpg-system           	1       	2026-08-23 18:35:22.841169369 +0000 UTC	deployed	cloudnative-pg-0.29.0                 	1.30.0     
external-secrets    	external-secrets      	3       	2026-08-16 19:44:17.756739716 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	16      	2026-09-11 15:51:51.079021102 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	8       	2026-08-16 19:44:19.392287363 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
kyverno             	kyverno               	1       	2026-09-20 11:39:18.941723567 +0000 UTC	deployed	kyverno-3.9.1                         	v1.19.1    
kyverno-policies    	kyverno               	1       	2026-09-20 11:39:56.894631411 +0000 UTC	deployed	kyverno-policies-3.9.1                	v1.19.1    
loki                	logging               	15      	2026-09-20 10:40:01.974860793 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
metrics-server      	kube-system           	1       	2026-09-15 13:27:45.896794695 +0000 UTC	deployed	metrics-server-3.14.0                 	0.9.0      
monitoring          	monitoring            	36      	2026-09-18 13:06:08.622383879 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
reloader            	reloader              	1       	2026-09-15 00:36:24.969024643 +0000 UTC	deployed	reloader-2.2.17                       	v1.4.22    
seaweedfs           	seaweedfs             	26      	2026-09-21 17:38:59.832215755 +0000 UTC	deployed	seaweedfs-4.44.0                      	4.44       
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
daily-backup    Enabled   0 2 * * *   59m          301d   false
weekly-backup   Enabled   0 3 * * 0   3d           301d   false
```

## Warning Events (Recent)
```
NAMESPACE                LAST SEEN   TYPE      REASON                 OBJECT                                                                  MESSAGE
default                  8m58s       Warning   PolicyViolation        clusterpolicy/restrict-seccomp-strict                                   Pod velero/pihole-default-kopia-maintain-job-1790131917118-xjqtn: [check-seccomp-strict] fail; validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
default                  59m         Warning   PolicyViolation        clusterpolicy/disallow-privilege-escalation                             Pod awx/my-awx-web-f9c4bb98d-wcn4j: [privilege-escalation] fail; validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/initContainers/0/securityContext/
awx                      114m        Warning   PolicyViolation        pod/automation-job-40012-9cgs9                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      114m        Warning   PolicyViolation        pod/automation-job-40012-9cgs9                                          policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
awx                      114m        Warning   PolicyViolation        pod/automation-job-40012-9cgs9                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      114m        Warning   PolicyViolation        pod/automation-job-40012-9cgs9                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      114m        Warning   PolicyViolation        pod/automation-job-40012-9cgs9                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      114m        Warning   PolicyViolation        pod/automation-job-40012-9cgs9                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      114m        Warning   PolicyViolation        pod/automation-job-40012-9cgs9                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      107m        Warning   PolicyViolation        pod/automation-job-40014-tmdtk                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      107m        Warning   PolicyViolation        pod/automation-job-40014-tmdtk                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      107m        Warning   PolicyViolation        pod/automation-job-40014-tmdtk                                          policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
awx                      107m        Warning   PolicyViolation        pod/automation-job-40014-tmdtk                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      107m        Warning   PolicyViolation        pod/automation-job-40014-tmdtk                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
