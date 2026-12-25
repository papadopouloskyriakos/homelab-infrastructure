# K8s Cluster Snapshot

**Date:** 2026-12-25 03:00:01 UTC | **Host:** nlk8s-ctrl01 | **Version:** 3.1.0

> 📖 Full documentation: [Nuclear Lighters Infrastructure README](https://gitlab.example.net/infrastructure/nl/production/-/blob/main/README.md)

## Health Status: 🔴 CRITICAL

| Check | Status |
|-------|--------|
| Unhealthy Pods | 10 |
| Pending PVCs | 0 |
| Warning Events (last 1h) | 2364 |

## Overview

| Metric | Value |
|--------|-------|
| K8s Version | v1.36.8 |
| Nodes | 7 (3 ctrl, 4 workers) |
| Pods | 176 |
| Services | 85 |
| PVCs | 14 |
| Helm Releases | 18 |

## Custom Resources

| Resource | Count |
|----------|-------|
| ArgoCD Applications | 4 |
| External Secrets | 20 |
| Certificates | 24 |

## Nodes
```
NAME                 STATUS                        ROLES           AGE    VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION             CONTAINER-RUNTIME
nlk8s-ctrl01   Ready                         control-plane   416d   v1.36.8   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-44-generic (amd64)   containerd://2.4.3
nlk8s-ctrl02   NotReady                      control-plane   414d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   6.17.13-3-pve (amd64)      containerd://2.1.5
nlk8s-ctrl03   Ready                         control-plane   416d   v1.36.8   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-42-generic (amd64)   containerd://2.4.3
nlk8s-node01    NotReady,SchedulingDisabled   worker          415d   v1.36.3   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-34-generic (amd64)   containerd://2.1.5
nlk8s-node02    Ready                         worker          415d   v1.36.8   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-42-generic (amd64)   containerd://2.4.3
nlk8s-node03    Ready                         worker          415d   v1.36.8   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-42-generic (amd64)   containerd://2.4.3
nlk8s-node04    Ready                         worker          415d   v1.36.8   10.0.X.X   <none>        Ubuntu 24.04.4 LTS   7.0.0-44-generic (amd64)   containerd://2.4.3
```

## Unhealthy Pods
```
cilium-spire             spire-agent-hrngt                                                 1/1   Terminating   20 (81d ago)      130d
cilium-spire             spire-agent-zqpt4                                                 1/1   Terminating   288 (81d ago)     130d
kube-system              cilium-c8kqc                                                      1/1   Terminating   12 (81d ago)      130d
kube-system              cilium-envoy-brdkr                                                1/1   Terminating   10 (81d ago)      130d
kube-system              cilium-envoy-dzx97                                                1/1   Terminating   12 (81d ago)      130d
kube-system              cilium-g5h5t                                                      1/1   Terminating   10 (81d ago)      130d
monitoring               meshsat-status-heartbeat-29962290-fzrns                           0/1   Error         0                 4d23h
monitoring               meshsat-status-heartbeat-29962411-x9hnk                           0/1   Error         0                 4d21h
monitoring               meshsat-status-heartbeat-29968795-pbqn8                           0/1   Error         0                 11h
velero                   monitoring-default-kopia-maintain-job-1790197917279-s5f69         0/1   Error         0                 92d
```

## Deployments
```
NAMESPACE                NAME                                              READY   UP-TO-DATE   AVAILABLE   AGE
argocd                   argocd-applicationset-controller                  1/1     1            1           394d
argocd                   argocd-notifications-controller                   1/1     1            1           285d
argocd                   argocd-redis                                      1/1     1            1           394d
argocd                   argocd-repo-server                                2/2     2            2           394d
argocd                   argocd-server                                     2/2     2            2           394d
awx                      awx-operator-controller-manager                   1/1     1            1           415d
awx                      my-awx-task                                       1/1     1            1           415d
awx                      my-awx-web                                        1/1     1            1           415d
backup-gateway           backup-gateway                                    2/2     2            2           92d
bentopdf                 bentopdf                                          1/1     1            1           390d
cert-manager             cert-manager                                      1/1     1            1           389d
cert-manager             cert-manager-cainjector                           1/1     1            1           389d
cert-manager             cert-manager-webhook                              1/1     1            1           389d
cnpg-system              cnpg-cloudnative-pg                               2/2     2            2           123d
echo-server              echo-server                                       1/1     1            1           284d
external-secrets         external-secrets                                  1/1     1            1           390d
external-secrets         external-secrets-cert-controller                  1/1     1            1           390d
external-secrets         external-secrets-webhook                          1/1     1            1           390d
gatus                    gatus                                             1/1     1            1           373d
gitlab-agent-k8s-agent   k8s-agent-gitlab-agent-v2                         2/2     2            2           395d
ingress-nginx            ingress-nginx-controller                          2/2     2            2           414d
kube-system              cilium-operator                                   1/1     1            1           391d
kube-system              clustermesh-apiserver                             1/1     1            1           383d
kube-system              coredns                                           2/2     2            2           416d
kube-system              hubble-relay                                      1/1     1            1           391d
kube-system              hubble-ui                                         1/1     1            1           391d
kube-system              metrics-server                                    1/1     1            1           100d
kube-system              tetragon-operator                                 1/1     1            1           370d
kubernetes-dashboard     kubernetes-dashboard-api                          1/1     1            1           377d
kubernetes-dashboard     kubernetes-dashboard-auth                         1/1     1            1           377d
kubernetes-dashboard     kubernetes-dashboard-kong                         1/1     1            1           377d
kubernetes-dashboard     kubernetes-dashboard-metrics-scraper              1/1     1            1           377d
kubernetes-dashboard     kubernetes-dashboard-web                          1/1     1            1           377d
kyverno                  kyverno-admission-controller                      1/1     1            1           95d
kyverno                  kyverno-reports-controller                        1/1     1            1           95d
monitoring               bgpalerter                                        1/1     1            1           375d
monitoring               monitoring-grafana                                2/2     2            2           257d
monitoring               monitoring-kube-prometheus-operator               1/1     1            1           257d
monitoring               monitoring-kube-state-metrics                     1/1     1            1           257d
monitoring               snmp-exporter                                     1/1     1            1           377d
monitoring               thanos-query                                      2/2     2            2           378d
nfs-provisioner          nfs-provisioner-nfs-subdir-external-provisioner   1/1     1            1           414d
pihole                   pihole                                            1/1     1            1           390d
reloader                 reloader-reloader                                 1/1     1            1           101d
velero                   velero                                            1/1     1            1           394d
velero                   velero-ui                                         1/1     1            1           394d
well-known               well-known                                        1/1     1            1           372d
```

## StatefulSets
```
NAMESPACE      NAME                                                   READY   AGE
argocd         argocd-application-controller                          1/1     394d
awx            my-awx-postgres-15                                     1/1     415d
cilium-spire   spire-server                                           1/1     391d
logging        loki                                                   1/1     370d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager   2/2     257d
monitoring     prometheus-monitoring-kube-prometheus-prometheus       2/2     257d
monitoring     thanos-compactor                                       1/1     100d
monitoring     thanos-store                                           2/2     378d
synology-csi   synology-csi-controller                                1/1     392d
```

## Services (LoadBalancer)
```
NAMESPACE       NAME                       TYPE           CLUSTER-IP       EXTERNAL-IP     PORT(S)                      AGE
ingress-nginx   ingress-nginx-controller   LoadBalancer   10.103.32.106    10.0.X.X   80:31689/TCP,443:30327/TCP   414d
kube-system     clustermesh-apiserver      LoadBalancer   10.102.123.248   10.0.X.X   2379:30462/TCP               383d
kube-system     hubble-relay-lb            LoadBalancer   10.110.32.130    10.0.X.X   80:30629/TCP                 391d
logging         promtail-syslog            LoadBalancer   10.105.64.19     10.0.X.X   514:30623/TCP                389d
pihole          pihole-dns-lb              LoadBalancer   10.99.196.72     10.0.X.X   53:31803/UDP                 391d
pihole          pihole-dns-tcp-lb          LoadBalancer   10.106.199.199   10.0.X.X   53:30438/TCP                 391d
```

## Ingresses
```
NAMESPACE              NAME                   CLASS   HOSTS                                                   ADDRESS         PORTS     AGE
argocd                 argocd-server          nginx   argocd.example.net                              10.0.X.X   80, 443   394d
awx                    awx                    nginx   awx.example.net                                 10.0.X.X   80        393d
bentopdf               bentopdf               nginx   bentopdf.example.net                            10.0.X.X   80        390d
echo-server            echo-server            nginx   echo.example.net                                10.0.X.X   80        284d
gatus                  gatus                  nginx   nl-gatus.example.net                            10.0.X.X   80, 443   373d
kube-system            hubble-ui              nginx   nl-hubble.example.net                           10.0.X.X   80        378d
kubernetes-dashboard   kubernetes-dashboard   nginx   nl-k8s.example.net                              10.0.X.X   80        377d
monitoring             goldpinger             nginx   goldpinger.example.net                          10.0.X.X   80        382d
monitoring             grafana                nginx   grafana.example.net                             10.0.X.X   80        393d
monitoring             prometheus             nginx   nl-prometheus.example.net                       10.0.X.X   80        377d
monitoring             thanos-query           nginx   nl-thanos.example.net                           10.0.X.X   80        378d
pihole                 pihole-ingress         nginx   pihole.example.net                              10.0.X.X   80        395d
velero                 velero-ui              nginx   velero.example.net                              10.0.X.X   80        394d
well-known             well-known             nginx   status.example.net,kyriakos.papadopoulos.tech   10.0.X.X   80, 443   372d
```

## PVCs
```
NAMESPACE      NAME                                                                                                             STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS                              VOLUMEATTRIBUTESCLASS   AGE
awx            my-awx-projects                                                                                                  Bound    awx-projects-pv                            50Gi       RWX            nfs-sc                                    <unset>                 415d
awx            postgres-15-my-awx-postgres-15-0                                                                                 Bound    pvc-096c2a77-83f8-4472-9c6a-d05354db188b   50Gi       RWO            synology-csi-nl-nas01-iscsi-retain   <unset>                 392d
cilium-spire   spire-data-spire-server-0                                                                                        Bound    pvc-6f3da11a-d6a0-4cd0-8f14-d35dfd334075   1Gi        RWO            nfs-client                                <unset>                 391d
gatus          gatus-data                                                                                                       Bound    pvc-27e7fb57-1824-4691-8bdf-d6fe8cf4308e   1Gi        RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 373d
logging        storage-loki-0                                                                                                   Bound    pvc-6ed8d5cf-de3a-4647-b708-4d1c536b65a3   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 370d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-0   Bound    pvc-3b708d56-3b79-49ea-a25e-826f93a27762   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 392d
monitoring     alertmanager-monitoring-kube-prometheus-alertmanager-db-alertmanager-monitoring-kube-prometheus-alertmanager-1   Bound    pvc-43ae5296-9b04-4c14-9289-732302125f42   10Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 392d
monitoring     data-thanos-compactor-0                                                                                          Bound    pvc-084b276c-cd96-418b-b812-8ab544f266e0   100Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 378d
monitoring     data-thanos-store-0                                                                                              Bound    pvc-4626b504-0d0e-400f-bcad-11bac07a620e   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 378d
monitoring     data-thanos-store-1                                                                                              Bound    pvc-8131f71b-9d24-4dff-9921-a7c29f7e685f   20Gi       RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 378d
monitoring     monitoring-grafana                                                                                               Bound    pvc-26b180d1-3238-4a65-8fda-46fdf173d4ee   20Gi       RWO            nfs-client                                <unset>                 257d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0           Bound    pvc-30059af5-533d-4b55-ad69-9484a5b33146   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 392d
monitoring     prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-1           Bound    pvc-29a9cde0-87a3-44c2-a736-847004b99a2e   200Gi      RWO            synology-csi-nl-nas01-iscsi-delete   <unset>                 392d
pihole         pihole-data                                                                                                      Bound    pvc-b45463d9-aa5b-483e-92b8-54fee6635219   1Gi        RWO            nfs-client                                <unset>                 395d
```

## Helm Releases
```
NAME                	NAMESPACE             	REVISION	UPDATED                                	STATUS  	CHART                                 	APP VERSION
argocd              	argocd                	10      	2026-08-22 21:03:45.885765007 +0000 UTC	deployed	argo-cd-7.7.10                        	v2.13.2    
cert-manager        	cert-manager          	4       	2026-08-16 20:22:17.02474649 +0000 UTC 	deployed	cert-manager-v1.17.1                  	v1.17.1    
cilium              	kube-system           	24      	2026-12-16 02:37:25.750193694 +0000 UTC	deployed	cilium-1.20.5                         	1.20.5     
cnpg                	cnpg-system           	1       	2026-08-23 18:35:22.841169369 +0000 UTC	deployed	cloudnative-pg-0.29.0                 	1.30.0     
external-secrets    	external-secrets      	3       	2026-08-16 19:44:17.756739716 +0000 UTC	deployed	external-secrets-1.1.1                	v1.1.1     
ingress-nginx       	ingress-nginx         	17      	2026-09-26 07:25:33.516214415 +0000 UTC	deployed	ingress-nginx-4.15.1                  	1.15.1     
k8s-agent           	gitlab-agent-k8s-agent	8       	2026-08-16 19:44:19.392287363 +0000 UTC	deployed	gitlab-agent-2.28.0                   	v19.1.0    
kubernetes-dashboard	kubernetes-dashboard  	2       	2026-02-25 19:02:27.096604857 +0000 UTC	deployed	kubernetes-dashboard-7.14.0           	           
kyverno             	kyverno               	1       	2026-09-20 11:39:18.941723567 +0000 UTC	deployed	kyverno-3.9.1                         	v1.19.1    
kyverno-policies    	kyverno               	1       	2026-09-20 11:39:56.894631411 +0000 UTC	deployed	kyverno-policies-3.9.1                	v1.19.1    
loki                	logging               	18      	2026-09-25 01:35:16.010887664 +0000 UTC	deployed	loki-6.55.0                           	3.6.7      
metrics-server      	kube-system           	1       	2026-09-15 13:27:45.896794695 +0000 UTC	deployed	metrics-server-3.14.0                 	0.9.0      
monitoring          	monitoring            	42      	2026-12-11 12:39:08.277901712 +0000 UTC	deployed	kube-prometheus-stack-79.12.0         	v0.86.2    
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
daily-backup    Enabled   0 2 * * *   60m          394d   false
weekly-backup   Enabled   0 3 * * 0   5d           394d   false
```

## Warning Events (Recent)
```
NAMESPACE                LAST SEEN   TYPE      REASON            OBJECT                                                                  MESSAGE
default                  50m         Warning   PolicyViolation   clusterpolicy/restrict-seccomp-strict                                   ReplicaSet kube-system/clustermesh-apiserver-6c8cd7bb6f: [autogen-check-seccomp-strict] fail; validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule autogen-check-seccomp-strict[0] failed at path /spec/template/spec/securityContext/seccompProfile/ rule autogen-check-seccomp-strict[1] failed at path /spec/template/spec/initContainers/0/securityContext/seccompProfile/
default                  51m         Warning   PolicyViolation   clusterpolicy/restrict-seccomp-strict                                   ReplicaSet monitoring/bgpalerter-b7bc9c8c: [autogen-check-seccomp-strict] fail; validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule autogen-check-seccomp-strict[0] failed at path /spec/template/spec/securityContext/seccompProfile/ rule autogen-check-seccomp-strict[1] failed at path /spec/template/spec/initContainers/0/securityContext/
awx                      53m         Warning   PolicyViolation   pod/automation-job-48632-gwjt8                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      53m         Warning   PolicyViolation   pod/automation-job-48632-gwjt8                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      53m         Warning   PolicyViolation   pod/automation-job-48632-gwjt8                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      53m         Warning   PolicyViolation   pod/automation-job-48632-gwjt8                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
awx                      53m         Warning   PolicyViolation   pod/automation-job-48632-gwjt8                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      53m         Warning   PolicyViolation   pod/automation-job-48632-gwjt8                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      53m         Warning   PolicyViolation   pod/automation-job-48632-gwjt8                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      43m         Warning   PolicyViolation   pod/automation-job-48634-wnqzx                                          policy disallow-capabilities-strict/require-drop-all fail: validation failure: Containers must drop `ALL` capabilities.
awx                      43m         Warning   PolicyViolation   pod/automation-job-48634-wnqzx                                          policy disallow-capabilities-strict/adding-capabilities-strict pass: rule passed
awx                      43m         Warning   PolicyViolation   pod/automation-job-48634-wnqzx                                          policy require-run-as-nonroot/run-as-non-root fail: validation error: Running as root is not allowed. Either the field spec.securityContext.runAsNonRoot must be set to `true`, or the fields spec.containers[*].securityContext.runAsNonRoot, spec.initContainers[*].securityContext.runAsNonRoot, and spec.ephemeralContainers[*].securityContext.runAsNonRoot must be set to `true`. rule run-as-non-root[0] failed at path /spec/securityContext/runAsNonRoot/ rule run-as-non-root[1] failed at path /spec/containers/0/securityContext/
awx                      43m         Warning   PolicyViolation   pod/automation-job-48634-wnqzx                                          policy disallow-privilege-escalation/privilege-escalation fail: validation error: Privilege escalation is disallowed. The fields spec.containers[*].securityContext.allowPrivilegeEscalation, spec.initContainers[*].securityContext.allowPrivilegeEscalation, and spec.ephemeralContainers[*].securityContext.allowPrivilegeEscalation must be set to `false`. rule privilege-escalation failed at path /spec/containers/0/securityContext/
awx                      43m         Warning   PolicyViolation   pod/automation-job-48634-wnqzx                                          policy restrict-seccomp-strict/check-seccomp-strict fail: validation error: Use of custom Seccomp profiles is disallowed. The fields spec.securityContext.seccompProfile.type, spec.containers[*].securityContext.seccompProfile.type, spec.initContainers[*].securityContext.seccompProfile.type, and spec.ephemeralContainers[*].securityContext.seccompProfile.type must be set to `RuntimeDefault` or `Localhost`. rule check-seccomp-strict[0] failed at path /spec/securityContext/seccompProfile/ rule check-seccomp-strict[1] failed at path /spec/containers/0/securityContext/
```

---
*Generated by k8s-cluster-snapshot.sh v3.1.0*
