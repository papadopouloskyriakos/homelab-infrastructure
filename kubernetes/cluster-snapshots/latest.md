# K8s Cluster Snapshot

**Date:** 2026-09-26 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 20 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 2460 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.36.3 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 191 |
| Services | 85 |
| PVCs | 14 |
| Helm Releases | 18 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 19 |
| Certificates | 22 |

## Nodes
```
NAME                 STATUS   ROLES           AGE    VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION             CONTAINER-RUNTIME
nlk8s-ctrl01   Ready    control-plane   326d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-ctrl02   Ready    control-plane   324d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   6.17.13-3-pve (amd64)      containerd://2.1.5
nlk8s-ctrl03   Ready    control-plane   326d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-28-generic (amd64)   containerd://2.1.5
nlk8s-node01    Ready    worker          325d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-31-generic (amd64)   containerd://2.1.5
nlk8s-node02    Ready    worker          325d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-30-generic (amd64)   containerd://2.1.5
nlk8s-node03    Ready    worker          325d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-30-generic (amd64)   containerd://2.1.5
nlk8s-node04    Ready    worker          325d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-31-generic (amd64)   containerd://2.1.5
```

## Unhealthy Pods
```
awx                      awx-pg-dump-29832735-9kk5w                                        0/1   Error       0                4d22h
awx                      awx-pg-dump-29832735-fdmmq                                        0/1   Error       0                4d22h
awx                      awx-pg-dump-29832735-jtdwq                                        0/1   Error       0                4d22h
awx                      awx-pg-dump-29834175-7k7j8                                        0/1   Error       0                3d22h
awx                      awx-pg-dump-29834175-h4bmp                                        0/1   Error       0                3d22h
awx                      awx-pg-dump-29834175-hslcb                                        0/1   Error       0                3d22h
awx                      awx-pg-dump-29835615-jsf4r                                        0/1   Error       0                2d22h
awx                      awx-pg-dump-29835615-sk6jx                                        0/1   Error       0                2d22h
awx                      awx-pg-dump-29835615-xjwgx                                        0/1   Error       0                2d22h
monitoring               meshsat-status-heartbeat-29839436-h44tt                           0/1   Error       0                7h4m
monitoring               meshsat-status-heartbeat-29839464-q2zcb                           0/1   Error       0                6h36m
velero                   awx-default-kopia-maintain-job-1790197609192-kgk5z                0/1   Error       0                2d5h
velero                   awx-default-kopia-maintain-job-1790197913232-l749m                0/1   Error       0                2d5h
velero                   awx-default-kopia-maintain-job-1790198218290-d2g6j                0/1   Error       0                2d5h
velero                   monitoring-default-kopia-maintain-job-1790197613242-pc7bq         0/1   Error       0                2d5h
velero                   monitoring-default-kopia-maintain-job-1790197917279-s5f69         0/1   Error       0                2d5h
velero                   monitoring-default-kopia-maintain-job-1790198209194-96r7j         0/1   Error       0                2d5h
velero                   pihole-default-kopia-maintain-job-1790197618280-wvmf6             0/1   Error       0                2d5h
velero                   pihole-default-kopia-maintain-job-1790197909193-mxplz             0/1   Error       0                2d5h
velero                   pihole-default-kopia-maintain-job-1790198213248-gg9tr             0/1   Error       0                2d5h
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           304d
argocd                   argocd-notifications-controller                   1/1     1            1           195d
argocd                   argocd-redis                                      1/1     1            1           304d
argocd                   argocd-repo-server                                2/2     2            2           304d
argocd                   argocd-server                                     2/2     2            2           304d
awx                      awx-operator-controller-manager                   1/1     1            1           325d
awx                      my-awx-task                                       1/1     1            1           325d
awx                      my-awx-web                                        1/1     1            1           325d
backup-gateway           backup-gateway                                    2/2     2            2           2d6h
bentopdf                 bentopdf                                          1/1     1            1           300d
cert-manager             cert-manager                                      1/1     1            1           299d
cert-manager             cert-manager-cainjector                           1/1     1            1           299d
cert-manager             cert-manager-webhook                              1/1     1            1           299d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           33d
echo-server              echo-server                                       1/1     1            1           194d
external-secrets         external-secrets                                  1/1     1            1           300d
external-secrets         external-secrets-cert-controller                  1/1     1            1           300d
external-secrets         external-secrets-webhook                          1/1     1            1           300d
gatus                    gatus                                             1/1     1            1           283d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           305d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           324d
kube-system              cilium-operator                                   1/1     1            1           301d
kube-system              clustermesh-apiserver                             1/1     1            1           293d
kube-system              coredns                                           2/2     2            2           326d
kube-system              hubble-relay                                      1/1     1            1           301d
kube-system              hubble-ui                                         1/1     1            1           301d
kube-system              metrics-server                                    1/1     1            1           10d
kube-system              tetragon-operator                                 1/1     1            1           280d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           287d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           287d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           287d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           287d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           287d
kyverno                  kyverno-admission-controller                      1/1     1            1           5d15h
kyverno                  kyverno-reports-controller                        1/1     1            1           5d15h
monitoring               bgpalerter                                        1/1     1            1           285d
monitoring               monitoring-grafana                                2/2     2            2           167d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           167d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           167d
monitoring               snmp-exporter                                     1/1     1            1           287d
monitoring               thanos-query                                      2/2     2            2           288d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           324d
pihole                   pihole                                            1/1     1            1           300d
reloader                 reloader-reloader                                 1/1     1            1           11d
velero                   velero                                            1/1     1            1           304d
velero                   velero-ui                                         1/1     1            1           304d
well-known               well-known                                        1/1     1            1           282d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     304d
awx            my-awx-postgres-15                                     1/1     325d
cilium-spire   spire-server                                           1/1     301d
logging        loki                                                   1/1     280d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     167d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     167d
monitoring     thanos-compactor                                       1/1     10d
monitoring     thanos-store                                           2/2     288d
synology-csi   synology-csi-controller                                1/1     302d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   324d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               293d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 301d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                299d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 301d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 301d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net                              10.0.X.X   80, 443   304d
awx                    awx                    nginx   awx.example.net                                 10.0.X.X   80        303d
bentopdf               bentopdf               nginx   bentopdf.example.net                            10.0.X.X   80        300d
echo-server            echo-server            nginx   echo.example.net                                10.0.X.X   80        194d
gatus                  gatus                  nginx   nl-gatus.example.net                            10.0.X.X   80, 443   283d
kube-system            hubble-ui              nginx   nl-hubble.example.net                           10.0.X.X   80        288d
kubernetes-dashboard   kubernetes-dashboard   nginx   nl-k8s.example.net                              10.0.X.X   80        287d
monitoring             goldpinger             nginx   goldpinger.example.net                          10.0.X.X   80        292d
monitoring             grafana                nginx   grafana.example.net                             10.0.X.X   80        303d
monitoring             prometheus             nginx   nl-prometheus.example.net                       10.0.X.X   80        287d
monitoring             thanos-query           nginx   nl-thanos.example.net                           10.0.X.X   80        288d
pihole                 pihole-ingress         nginx   pihole.example.net                              10.0.X.X   80        305d
velero                 velero-ui              nginx   velero.example.net                              10.0.X.X   80        304d
well-known             well-known             nginx   status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   282d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 325d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 302d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 301d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 283d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 280d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 302d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 302d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 288d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 288d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 288d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 167d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 302d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 302d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 305d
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
loki                	logging               	18      	2026-09-25 01:35:16.010887664 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
metrics-server      	kube-system           	1       	2026-09-15 13:27:45.896794695 +0000 UTC	deployed	metrics-server-3.14.0                 	0.9.0      
monitoring          	monitoring            	37      	2026-09-23 17:55:24.995682901 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
nfs-provisioner     	nfs-provisioner       	9       	2026-08-16 19:44:19.484898096 +0000 UTC	deployed	nfs-subdir-external-provisioner-4.0.18	4.0.2      
promtail            	logging               	8       	2026-03-14 22:22:09.209112925 +0000 UTC	deployed	promtail-6.17.1                       	3.5.1      
reloader            	reloader              	1       	2026-09-15 00:36:24.969024643 +0000 UTC	deployed	reloader-2.2.17                       	v1.4.22    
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
daily-backup    Enabled   0 2 * * *   59m          304d   false
weekly-backup   Enabled   0 3 * * 0   5d23h        304d   false
```

## Warning Events (Recent)
```
NAMESPACE                LAST SEEN   TYPE      REASON            OBJECT                                                                  MESSAGE
default                  58m         Warning   PolicyViolation   clusterpolicy/restrict-seccomp-strict                                   DaemonSet velero/node-agent: [autogen-check-seccomp-strict] fail; validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule autogen-check-seccomp-strict[0] failed at path /spec/template/spec/securityContext/seccompProfile/ rule autogen-check-seccomp-strict[1] failed at path /spec/template/spec/containers/0/securityContext/seccompProfile/
gitlab-agent-k8s-agent   59m         Warning   PolicyViolation   replicaset/k8s-agent-gitlab-agent-v2-785c94476d                         policy restrict-seccomp-strict/autogen-check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule autogen-check-seccomp-strict[0] failed at path /spec/template/spec/securityContext/seccompProfile/ rule autogen-check-seccomp-strict[1] failed at path /spec/template/spec/containers/0/securityContext/seccompProfile/
awx                      60m         Warning   PolicyViolation   pod/automation-job-40280-kkgc5                                          policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
awx                      60m         Warning   PolicyViolation   pod/automation-job-40280-kkgc5                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      60m         Warning   PolicyViolation   pod/automation-job-40280-kkgc5                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      59m         Warning   PolicyViolation   pod/automation-job-40280-kkgc5                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      59m         Warning   PolicyViolation   pod/automation-job-40280-kkgc5                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      59m         Warning   PolicyViolation   pod/automation-job-40280-kkgc5                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      59m         Warning   PolicyViolation   pod/automation-job-40280-kkgc5                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      54m         Warning   PolicyViolation   pod/automation-job-40281-9pdsl                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      54m         Warning   PolicyViolation   pod/automation-job-40281-9pdsl                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      54m         Warning   PolicyViolation   pod/automation-job-40281-9pdsl                                          policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
awx                      54m         Warning   PolicyViolation   pod/automation-job-40281-9pdsl                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      54m         Warning   PolicyViolation   pod/automation-job-40281-9pdsl                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
