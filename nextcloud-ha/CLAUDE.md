# Nextcloud HA Cluster (NCHA) — Complete Architecture

## Traffic Flow

```
INTERNET
    │
    ▼
DNS RR: nextcloud.example.net
    ├─ 10.0.X.X  (nlnpm01, NL)
    └─ 10.0.X.X   (grnpm01, GR)
    │
    ▼
NPM (Nginx Proxy Manager) — SSL termination, proxy to HAProxy
    (custom `upstream nextcloud.example.net` in /data/nginx/custom/http_top.conf:
     .140 + .158, on BOTH NL and GR NPM; NOT in git)
    │
    ▼
HAProxy (L7, active/backup, Docker)
    ├─ 10.0.X.X  haproxy01 (pve01) — nc01 PRIMARY, nc02 BACKUP
    │     ⚠ pve01 down 2026-09-30: marked `down` in both NPM upstreams, `.158` `max_fails=0` (see § Nextcloud slow)
    └─ 10.0.X.X  haproxy02 (pve03) — nc02 PRIMARY, nc01 BACKUP (cross-site)
    │
    ├── :443  → Nextcloud frontends
    ├── :6380 → Redis (TCP passthrough)
    ├── :9980 → Collabora CODE
    └── :8404 → Stats dashboard
    │
    ▼
Nextcloud Frontends (Apache 2.4.58 + PHP 8.4.18 + PHP-FPM)
    ├─ 10.0.X.X  nc01 (QEMU, pve04) — PRIMARY
    └─ 10.0.X.X  nc02 (QEMU, pve01) — BACKUP
    │
    ├── DB  → proxysql.example.net:6033 (DNS RR, direct — not via HAProxy)
    ├── Cache → redis.example.net:6380 (DNS RR → HAProxy → Redis)
    ├── Files → NFS 10.0.X.X (file01 Pacemaker VIP, VLAN 88)
    ├── Media → NFS 10.0.X.X (syno01, VLAN 88)
    ├── Auth → FreeIPA LDAP (sec.example.net)
    ├── Preview → imaginary01:9000 (direct)
    ├── AI → gpu01:5000/24002/24003/24004 (direct, Apache ProxyPass)
    └── SMTP → smtp.example.net:25 (DNS RR)
```

## SSH Access

```bash
ssh -i ~/.ssh/one_key root@nlnc01
ssh -i ~/.ssh/one_key root@nlnc02
```

## Complete Host Inventory

### Layer 1: Entry Point (Nginx Proxy Manager)

| Host | VMID | PVE | IP | Role |
|------|------|-----|-----|------|
| nlnpm01 | 101100401 | nl-pve03 | 10.0.X.X | OpenResty 1.27.1. Proxies nextcloud.example.net to HAProxy. ~98 proxy configs total. |
| grnpm01 | — | gr-pve01 | 10.0.X.X | GR site entry point (DNS RR partner) |

### Layer 2: Load Balancer (HAProxy, Docker)

| Host | VMID | PVE | IP | Role |
|------|------|-----|-----|------|
| nlhaproxy01 | 101100402 | nl-pve01 | 10.0.X.X | HAProxy 3.3.5. Frontends: HTTPS(:443), Redis(:6380), ProxySQL(:6034), Collabora(:9980), Stats(:8404). nlnc01=PRIMARY. |
| nlhaproxy02 | 103101007 | nl-pve03 | 10.0.X.X | HAProxy 3.3.5. Same frontends, nlnc02=PRIMARY (cross-site failover). |

**HAProxy backends:**
- `nextcloud_servers` — nlnc01(.148) PRIMARY, nlnc02(.149) BACKUP. Old nextcloud01(.20)/nextcloud02(.120) still listed but STOPPED — should be removed.
- `proxysql_servers` — proxysql01(.152) PRIMARY, proxysql02(.154) BACKUP
- `redis_servers` — redis03(.125) PRIMARY, redis01(.123)+redis02(.124) BACKUP. **Note:** HAProxy uses TCP PING, can't detect Redis master. As of 2026-08-28 the actual master IS redis03 (failover after pve02's shutdown), so backend and reality currently align — they can diverge again after any failover.
- `collabora_backend` — on haproxy02 (live 2026-09-30): **code02(.159) PRIMARY, code01(.126) BACKUP**. code02 has `onboot: 0`, so after a reboot of pve03 or code02 Collabora silently falls back to code01. The haproxy.cfg files are NOT in git (only the compose files are).

### Layer 3: Nextcloud Application (Native Apache + PHP)

| Host | VMID | PVE | IPs | Version |
|------|------|-----|-----|---------|
| nlnc01 | 101101206 | nlpve04 | 10.0.X.X, 10.0.X.X | Nextcloud **33.0.7**, PHP **8.4.26** (sury PPA; 8.4.27 = php2shell fix pending AWX 51, 21 October 2026), Apache 2.4.58 |
| nlnc02 | 103101201 | nl-pve01 | 10.0.X.X, 10.0.X.X | Nextcloud **33.0.7**, PHP **8.4.24**, Apache 2.4.58 |

**PHP-FPM sizing and VM memory (fixed 2026-10-19):** nlnc01 runs `pm.max_children = 20`
(start 4, spare 4/8), sized for its 4 GB at about 75 MB per worker; Apache's
`MaxRequestWorkers 30` stays above it. Until 2026-10-19 this repo said 1500 while the live pool
had been cut to 10 on 2026-03-27 (backup `www.conf.bak.20260327-161551` on the host, reason not
recorded). With nc01 serving alone, 10 workers ran out under ordinary CalDAV sync bursts
(Thunderbird syncs every calendar at once): the limit was hit up to 61 times a day. The VM also
had `balloon: 2048` against `memory: 4096`, so nlpve04's auto-ballooning held the guest at
1.8 GB whenever the host was above 80 % used; it is now `balloon: 4096` (equal to memory, so it
never shrinks). ⚠ nc02's copy here still says 1500: when nl-pve01 returns, check nc02's live
value and set it to the same 20 (nc02 has 4 GB and no balloon floor).

**HAProxy connection cap (2026-11-26, IFRNLLEI01PRD-3014):** the four `nextcloud_servers` server
lines on nlhaproxy02 carry `maxconn 16`, so a CalDAV burst queues at HAProxy
(`timeout queue 30s`) instead of saturating Apache (30) and FPM (20) on the only live server.
Tested with 200 parallel PROPFINDs: all answered, `srv_conn` max 16, no 503. `haproxy.cfg`
(`/srv/haproxy/config/` on the host) is NOT in this repo, only the compose file is: edit in place
(single-file bind mount, keep the inode), validate with `docker exec -i haproxy haproxy -c -f
/dev/stdin`, reload with `docker kill -s HUP haproxy`. nlhaproxy01 needs the same edit when
it returns. ⚠ Count Nextcloud errors at NPM (proxy host 61 access log, `- 502, 502 502 -`), not
only at HAProxy: NPM showed 100-140 such 502s a day in November (mostly the Evolution calendar
sync at :00/:30) while HAProxy logged no 5xx. Whether the cap removes them: see the ticket.

**php2shell interim mitigation (21 October 2026, CVE-2026-109618/-109619, IFRNLLEI01PRD-2949):** `www.conf` on nc01
carries `php_admin_value[session.upload_progress.enabled] = 0` (backup `www.conf.bak-20261021-php2shell`); Nextcloud
does not use session upload progress (chunked WebDAV uploads), so keep it. It lives in the pool file, not php.ini, because
the SAPI php.ini are symlinks (§ OS patching). The real fix is php8.4 8.4.27 from the sury PPA via AWX template 51 (which
runs fine with nc02 unreachable: the job ends "failed" on nc02 only). **nc01's unattended-upgrades allows only Ubuntu
origins, so a sury security build is NOT auto-installed; the weekly AWX 51 run (Saturday 04:00 NL) is what patches PHP.**
Set the same pool line on nc02 when pve01 returns.

#### Upgrade status (2026-08-05: 32.0.6 → 32.0.13 → 33.0.7 DONE, IFRNLLEI01PRD-2235)

The EOL-driven chain ran in one window 2026-08-05 ~02:30–04:00 CEST. Next major is 34.0.2 —
no deadline pressure, schedule normally. Lessons that WILL bite the next upgrade:

- **Run the updater from a node with a healthy NFS client.** The 32 run from nc01 crawled
  ~45 min in the code-integrity check because nc01's NFSv4 state-manager thread
  (`[10.0.X.X-manager]`) had been stuck since file01's Aug-2 weekly NFS restart
  (`check lease failed ... error 13` in nc01 dmesg). Diagnostic signature: updater at ~1–2%
  CPU, `head -2 /proc/<pid>/stack` shows `nfs4_wait_clnt_recover`, while fresh processes on
  the same mount are fast. That is a wedged *client*, not slow storage. Fix = kill the
  updater chain, resume `occ upgrade` from the other node (shared code dir makes this safe),
  reboot the wedged node.
- **Restart php8.4-fpm + apache2 on BOTH nodes after the code swap.** OPcache keeps executing
  the OLD version's opcodes against the new code — nc02 returned HTTP 500 on every request
  until restarted.
- **A major disables incompatible apps silently mid-run** (33 disabled 9, incl. spreed,
  richdocuments, groupfolders, files_accesscontrol). `occ app:update --all` afterwards pulls
  compatible builds and re-enables them. Grep the updater output for `Disabled incompatible
  app:`. Note 7 apps (encryption, facerecognition, support, survey_client, suspicious_login,
  tasks, user_status) are disabled *by design* — don't "fix" them.
- **The updater can leave `loglevel => 0` (debug)** despite printing "Resetting log level" —
  check config.php afterwards; fix with `occ config:system:set loglevel --value=2 --type=integer`.
- Pretty URLs are NOT configured (`htaccess.RewriteBase` absent, always been so): bare
  `/login` 404s; `/` → `index.php/login` is the working entry path. Not upgrade damage.

#### OS patching (apt) — use AWX, never bare `apt upgrade` by hand

**⚠ php.ini symlink quirk:** on nc01/nc02 the SAPI configs are symlinks to one tuned file —
`/etc/php/<ver>/{apache2,fpm,phpdbg}/php.ini` → `/etc/php/<ver>/cli/php.ini` (the only
regular file, the source of truth). PHP package upgrades treat the SAPI paths as conffiles
and write **through the symlink**, clobbering `cli/php.ini`. A bare `apt upgrade` touching
any `php8.x-*` package destroys the tuning.

Use **AWX job template 51 "Nextcloud Weekly Update"**
(`common/production/ansible/playbooks/nextcloud/weekly_update.yaml`, also on a weekly
schedule): pre-flight asserts `cli/php.ini` is a regular file → removes the symlinks before
`apt full-upgrade` → recreates + asserts them after → restarts FPM/Apache → reboots — and
refuses to reboot if the symlink assertions fail. Nodes are done **serially** with per-node
LibreNMS maintenance, so OS patching IS rolling (the shared-OCFS2 no-rolling constraint
applies only to the Nextcloud code dir, not the OS). Verified worked 2026-08-05 (job 34099).

**⚠ It does NOT stop when a node is unreachable (found 2026-10-05).** In job 40868 (2026-10-03)
nc02 was down with pve01. Pre-flight dropped it silently, and the play then upgraded and **rebooted nc01, the only
live frontend**, which caused a full Nextcloud outage. The summary still claimed both nodes were updated. Until the playbook
aborts on an unreachable node, pause schedule 14 whenever nc01 or nc02 is down. Detail: common repo
`CLAUDE.md`, Nextcloud weekly details.

**🔴 THE APP TIER CANNOT BE ROLLING-UPGRADED.** `/var/www/nextcloud` is a **shared** NFSv4.2
mount of `10.0.X.X:/mnt/ocfs2/nextcloud/nextcloud-app` on **both** nc01 and nc02 — they
execute the *same files*, and both report the same version because there is only one copy. So:

- You upgrade **once**, not per node. Do not try to "do nc01 first".
- `maintenance:mode --on` takes the **entire service** down; HAProxy is left with no healthy
  backend in `nextcloud_servers`. This is a full outage window, not a failover.
- The nc01/nc02 pair gives you redundancy against *host* failure, **not** against an upgrade.

Prerequisites verified OK 2026-08-01: built-in `updater/` present, PHP 8.4.24, 3.6 TB free on the
app and data volumes, DB schema clean (`occ setupchecks` database section all green,
`needsDbUpgrade: false`).

**Back up explicitly first — do not rely on the existing chain.** Velero produced its first clean
backup on record only on 2026-07-30 and *"prove a restore"* is still an open item (see root
`CLAUDE.md`), and the app directory lives on the same DRBD/OCFS2 cluster as the data it would
restore from. Take a `mysqldump` of the `nextcloud` schema plus a copy of `config/` before
starting.

**Key config (config.php):**
- `datadirectory` → `/mnt/nextcloud-data` (NFS from nlcl01file01)
- `dbhost` → `proxysql.example.net:6033`
- `dbname` → `nextcloud`, `dbuser` → `nextcloud`
- `redis.host` → `redis.example.net`, `redis.port` → `6380`
- `memcache.local` → APCu, `memcache.distributed` + `memcache.locking` → Redis
- `REDACTED_08e8170a` → `http://nlimaginary01.example.net:9000`
- `facerecognition.external_model_url` → `10.0.X.X:5000` (nlgpu01)
- `trusted_proxies` → nlhaproxy01(.140), nlhaproxy02(.158), nlnpm01(.43), grnpm01(10.0.X.X)
- `ldapProviderFactory` → `OCA\User_LDAP\LDAPProviderFactory`
- Apache ProxyPass: `/exapps/context_chat_backend/` → nlgpu01:24002, `/exapps/llm2/` → nlgpu01:24003, `/exapps/text2image_stablediffusion2/` → nlgpu01:24004
- PHP-FPM on 127.0.0.1:9000

**NFS mounts (both nlnc01 and nlnc02, VLAN 88):**
- `10.0.X.X:/mnt/ocfs2/nextcloud/nextcloud-app` → `/var/www/nextcloud` (NFSv4.2, nconnect=8)
- `10.0.X.X:/mnt/ocfs2/nextcloud/nextcloud-data` → `/mnt/nextcloud-data` (NFSv4.2, nconnect=8)
- `10.0.X.X:/volume1/homes` → `/mnt/homes` (NFSv4.1, nconnect=8)
- `10.0.X.X:/volume1/Media` → `/mnt/Media` (NFSv4.1, nconnect=8)

### Layer 4: Database — moved to [`../dbcluster/CLAUDE.md`](../dbcluster/CLAUDE.md)

The Galera MariaDB + ProxySQL layer (nlcl01mariadb01/02, nlcl01garbd01,
nlproxysql01/02) is **shared infrastructure** — Nextcloud, paperless and CiviCRM all use
it — so since 2026-08-28 its documentation and config snapshots live in
[`native/dbcluster/`](../dbcluster/CLAUDE.md), not here. That doc carries the load-bearing
rules (single-writer `max_writers=1`, the `wsrep_auto_increment_control=OFF` data-integrity
hazard, the ProxySQL SQLite-not-cnf trap, the cnf include-order table).

What Nextcloud needs to know: it connects to `proxysql.example.net:6033` (DNS RR
.152 + .154, both proxies ACTIVE, NOT via HAProxy).

### Layer 5: Cache (Redis Sentinel)

| Host | VMID | PVE | IP | Role |
|------|------|-----|-----|------|
| nlredis01 | 102100402 | nl-pve01 | 10.0.X.X | Redis 8.6.1. Slave. Docker. |
| nlredis02 | 102100403 | **nlpve04** | 10.0.X.X | Redis 8.6.1. **Slave** (verified 2026-08-28: `role:slave`, master .125). Migrated off the powered-off pve02; vzdump coverage moved to the pve04 Sat job 2026-08-28 (IFRNLLEI01PRD-2818). Docker. |
| nlredis03 | 102100404 | nl-pve03 | 10.0.X.X | Redis 8.6.1. **Master** (since the pve02 shutdown failover). Docker. |

**DNS:** `redis.example.net` → RR 10.0.X.X + .158 (HAProxy, ports 6380→6379)
**Sentinel master:** `mymaster` at redis03 (10.0.X.X:6379) as of 2026-08-28 — moves on failover, verify with `sentinel master mymaster`, never from this line. 3 sentinels, quorum=2.
**Note:** Nextcloud connects via HAProxy TCP proxy (:6380), not directly via Sentinel. HAProxy can't detect master — uses PING/PONG health check only.

### Layer 6: Shared Storage (DRBD + OCFS2 + NFS)

| Host | VMID | PVE | IPs | Role |
|------|------|-----|-----|------|
| nlcl01file01 | VM | nl-pve01 | 10.0.X.X, 10.0.X.X | DRBD Primary + OCFS2. Serves NFS when it holds the VIP (Pacemaker-managed). 3.7TB, 77GB used (3%). |
| nlcl01file02 | VM | nl-pve03 | 10.0.X.X, 10.0.X.X | DRBD Primary + OCFS2. Serves NFS when it holds the VIP. **Holds the VIP as of 2026-09-18** (moved 04:00:05 via `crm_resource` on file02; no `cli-` constraint left behind). |
| nlcl01filearb01 | VM | nl-nas01 | 10.0.X.X, 10.0.X.X | Corosync/Pacemaker quorum voter **and the DRBD quorum tiebreaker**: `/etc/drbd.d/r0.res` is identical on all three nodes (`node-id 2`, `disk none`, `quorum majority`), drbd-dkms 9.3.2, `drbd@r0.target` enabled. **Connected since 2026-09-17 23:47Z** (it had been StandAlone since the 2026-08-30 boot; on 09-17 that left file02 at 1 of 3 when file01 died, DRBD `susp-io`, o2cb self-fenced file02, NFS down until file01 returned, IFRNLLEI01PRD-2860). ⚠ **A diskless node cannot join two established Primaries**: the far Primary declines the connect (`rv = -10`, nothing logged on the decliner). To (re)join it: `crm node standby` one data node (NFS stays put, stickiness 100 > preference 50), `drbdadm connect r0:<peer>` on both the arb and the remaining Primary, then `crm node online`; the returning node joins the pair on its own. The Sunday 03:00 triple reboot can therefore strand it again if both data nodes promote before the arb connects; reboot the arb first, or check `drbdadm status` for `filearb01 ... peer-client:yes` after every update. Its VLAN 88 NIC is MTU 1500 vs 9000 on file01/02 (tolerated, should be aligned). |

**Pacemaker cluster:** 3 nodes online, 7 resources. DRBD dual-Primary mode with OCFS2 (cluster filesystem).
**NFS floating IP:** 10.0.X.X (Pacemaker `nfs-group`, moves between file01 and file02; read placement from `crm status`, never from this line). Both nlnc01 and nlnc02 mount from this IP.
**NFS export:** `/mnt/ocfs2` to `*(rw,no_root_squash)`

**Note:** This storage cluster is shared with HAHA — see [`../haha/CLAUDE.md`](../haha/CLAUDE.md). HAHA mounts `/mnt/ocfs2/iot/`.

### Layer 7: Backend Services

| Host | VMID | PVE | IP | Service | Port |
|------|------|-----|-----|---------|------|
| nlcode01 | 101101205 | nl-pve01 | 10.0.X.X | Collabora CODE (Docker) | 9980 |
| nlcode02 | 103101008 | nl-pve03 | 10.0.X.X | Collabora CODE (Docker). haproxy02's PRIMARY Collabora backend, but `onboot: 0`; started by hand 2026-09-30 while pve01 is down | 9980 |
| nlimaginary01 | 103101203 | nl-pve01 | 10.0.X.X | Imaginary image processing (Docker) | 9000 |
| nlwhiteboard01 | 103101202 | nl-pve01 | 10.0.X.X | Nextcloud Whiteboard (Docker) | — |
| nlhpb01 | 103101205 | nl-pve03 | 10.0.X.X | Talk HPB signaling (Docker). **QEMU VM, not an LXC** — use `qm`, not `pct` (`pct config 103101205` returns "config file does not exist" and sends you chasing a ghost). **Currently STOPPED with `onboot: 0`**, i.e. deliberately off, so `occ setupchecks` reports `✗ High-performance backend: Error: Server responded with: 502` and `signaling.example.net` (→ npm01 .43) 502s. Talk still works via internal signaling; STUN/TURN are separate (`stun.example.net:3478`). | 3478 (TURN), 8181 (signaling) |
| nlgpu01 | VM | nl-pve03 | 10.0.X.X | AI backends (Docker) | 5000 (facerecog), 24002 (chat), 24003 (LLM), 24004 (text2image) |

### Layer 8: Identity & DNS (FreeIPA)

| Host | VMID | PVE | IP | Role |
|------|------|-----|-----|------|
| nlfreeipa01 | 101100301 | nl-pve01 | 10.0.X.X | IPA 4.12.2. LDAP + Kerberos + DNS. Realm: `SEC.NUCLEARLIGHTERS.NET`. All 9 services running. |
| grfreeipa01 | — | gr-pve01 | — | GR site replica. DNS RR partner + LDAP replication. |

**FreeIPA manages:** DNS records (nextcloud, redis, proxysql, smtp RR entries), LDAP auth for Nextcloud, Kerberos.

### Layer 9: NAS Storage

| Host | Type | IPs | Role |
|------|------|-----|------|
| nl-nas01 | DS1621+ (physical) | 10.0.X.X, **10.0.X.X** | NFS: `/volume1/homes`, `/volume1/Media`. Also DRBD arbitrator host for filearb01. |
| nlsyno02 | DS1513+ (physical) | 10.0.X.X | Secondary NAS. |

## VLANs

| VLAN | Subnet | Purpose |
|------|--------|---------|
| 10 | 10.0.X.X/24 | Management + service traffic (all hosts) |
| 88 | 10.0.X.X/24 | NFS storage traffic (dedicated, high throughput). nlnc01↔nlcl01file01, nlnc02↔nlcl01file01, nl-nas01. |

## DNS Records (FreeIPA-managed, critical for Nextcloud)

| Record | Resolves To | Purpose |
|--------|-------------|---------|
| `nextcloud.example.net` | .43 (npm01-NL) + 10.0.X.X (npm01-GR) | User entry point (RR) |
| `redis.example.net` | .140 (nlhaproxy01) + .158 (nlhaproxy02) | Redis via HAProxy:6380 (RR). ⚠ .140 REMOVED 2026-09-30 while pve01 is down |
| `proxysql.example.net` | .152 (proxysql01) + .154 (proxysql02) | DB via ProxySQL:6033 direct (RR). ⚠ .152 REMOVED 2026-09-30 while pve01 is down |
| `code.example.net` | .140 (nlhaproxy01) + .158 (nlhaproxy02) | Collabora via HAProxy:9980 (RR, the richdocuments `wopi_url`). ⚠ .140 REMOVED 2026-09-30 while pve01 is down |
| `smtp.example.net` | .71 (NL) + 10.0.X.X (GR) | Outbound email (RR) |

## PVE Host Distribution (Failure Domains)

Live placement verified 2026-09-30 (`pvesh get /cluster/resources`); nc01/nc02 have swapped hosts since the lists were written.

**nl-pve01 (10.0.X.X):** nlhaproxy01, **nlnc02**, proxysql01, redis01, nlcl01file01, code01, **imaginary01, whiteboard01**. **All STOPPED: pve01 is powered off since 4 October 2026** (failing NVMe, YT-2864); garbd01 moved to pve03 that day
**nl-pve02 (10.0.X.X):** **POWERED OFF since 2026-08-25** (pending decommission decision). Its former guests migrated: garbd01 → pve01 (→ pve03 on 4 October 2026), redis02 → pve04 (verified live 2026-08-28).
**nl-pve03 (10.0.X.X):** nlnpm01, nlfreeipa01, nlhaproxy02, proxysql02, mariadb02, redis03, nlcl01file02, code02, hpb01 (stopped), nlgpu01
**nlpve04:** **nlnc01**, redis02, **mariadb01** — migrated off pve01; the host table (now in `../dbcluster/CLAUDE.md`) has said pve04 for a while but this list still said pve01. Verify placement with `pve_list_lxc`/`pvesh get /cluster/resources`, never from the VMID prefix.

**⚠ The DB single writer (mariadb02) also sits on pve03** — losing pve03 costs the write path
on top of half the HA cluster. Details in [`../dbcluster/CLAUDE.md`](../dbcluster/CLAUDE.md)
Failure Domains.

**Key risk:** nl-pve03 failure takes out half the HA cluster + the NL entry point (npm01), FreeIPA-NL, the DB single writer and gpu. nl-pve01 failure takes out haproxy01, nc02, imaginary/whiteboard, code01 + the NFS data node file01 — and, since the pve02 shutdown, also the Galera arbiter (garbd01). pve02 is already off (2026-08-25) with its guests re-homed, so it is no longer a failure domain.

## Config Snapshots in This Directory

| Host | Service | Configs Tracked |
|------|---------|-----------------|
| nlnc01 | Nextcloud | apache/nextcloud.conf, apache/adminer.conf, php/php.ini, php/www.conf, nextcloud-config/config.php, nextcloud-config/redis_sentinel.config.php, fstab, crontabs, systemd/nextcloud-ai-worker@.service + scripts/taskprocessing.sh (live `/etc/systemd/system/` and `/opt/nextcloud-ai-worker/`, instances @1-4 enabled on nc02, **DISABLED on nc01 2026-09-29 by operator order**; added 2026-09-18) |
| nlnc02 | Nextcloud | Same as nlnc01 (shared OCFS2 storage, identical app) |

## Troubleshooting Quick Reference

### Nextcloud shows Apache default page, `File not found.`, or 404 on one node only
**Cause:** that node's two `10.0.X.X` mounts are missing, so Apache and PHP-FPM serve the
empty local mountpoints. Happens when an nc node **boots while the NFS VIP is unavailable**: the
fstab entries were plain `hard` mounts with no `x-systemd.automount` or `mount-timeout`, so
systemd killed them at its 90 s default (`Mounting timed out. Terminating.`) and **never retried**.
**Fixed 2026-09-29** (see the durable fix below); this section stays for hosts without the change.
Nothing in the web stack depends on the mounts (no `RequiresMountsFor=`), so Apache starts anyway.

**Symptom from outside is intermittent**, because each HAProxy prefers a different node
(haproxy01 → nc01, haproxy02 → nc02), so only some requests land on the broken one. Test each node
directly instead of the public name:
```bash
for ip in 10.0.X.X 10.0.X.X; do curl -sk -H 'Host: nextcloud.example.net' https://$ip/status.php; echo; done
```
A healthy node returns the `{"installed":true,...}` JSON; the broken one returns 404 / `File not found.`

**Check with `findmnt`, not `ls` or `stat`:** the mountpoints exist as local dirs, so `stat` and
`cd` succeed on a broken node. `findmnt -t nfs4 | grep 88.20` must list both
`/var/www/nextcloud` and `/mnt/nextcloud-data`. `journalctl -b -u var-www-nextcloud.mount`
shows the boot-time timeout.

**Fix** (on the affected node, after confirming the VIP is up in `crm status`):
```bash
mount /var/www/nextcloud && mount /mnt/nextcloud-data
systemctl restart php8.4-fpm apache2
sudo -u www-data php /var/www/nextcloud/occ status   # expect maintenance: false
systemctl --failed                                   # then see the AI worker section below
```
systemd logs `Directory /mnt/nextcloud-data to mount over is not empty, mounting anyway` on
nc02. That is a stale `nextcloud.log` dated **2025-10-09** under the local mountpoint, left by
an earlier occurrence of this same failure. It is harmless (hidden once mounted) and is the
evidence that this recurs.

**Worked example 2026-09-17/18 (IFRNLLEI01PRD-2860):** during the pve01 cold drain, file02
self-fenced and nc02 rebooted at 23:01 while neither file node was serving. Its mounts timed out
at 23:02:34, and nc02 served an empty tree for **~11.5 h** until it was fixed by hand on 09-18.

**Durable fix, APPLIED 2026-09-29 (operator-approved, IFRNLLEI01PRD-2900):** both `10.0.X.X`
entries on both nodes now carry `_netdev,nofail,x-systemd.automount,x-systemd.mount-timeout=300`.
The mountpoint becomes an `autofs` trigger at boot, so Apache and PHP can never see the empty local
dir: the first access mounts the share and blocks until the VIP is there, and every later access
retries if a mount attempt timed out. No `RequiresMountsFor=` is needed. `findmnt -T <path>` shows
`autofs` + `nfs4` on a healthy node. Live-tested on nc02 (unmount → automount trigger → services
back, `status.php` JSON); nc01 got the fstab + `daemon-reload` only and picks it up at its next boot.
Recurrence that forced it: after drains #4 (09-28) and #5 (09-29) nc02 booted while the VIP was
moving and served an empty tree again.

### Nextcloud AI workers `failed` after any NFS outage (both nodes)
`nextcloud-ai-worker@1-4` (unit + script snapshotted under `<node>/nextcloud/systemd/` and
`scripts/`) run `occ background-job:worker -t 30` in a loop via `Restart=always`, with
`StartLimitBurst=10` / `StartLimitInterval=30` and **no `RestartSec`** (so the systemd default of
100 ms). A normal cycle restarts once per ~30 s and never approaches the limit. But when
`/var/www/nextcloud` is hung or empty, `occ` exits instantly, the ten restarts happen in about
one second, and the unit sits `failed` **permanently**: `Restart=always` does not survive the
start limit. Nextcloud AI task processing (Assistant, LLM, text2image via gpu01) then stays dead
while the web UI looks healthy.

On 2026-09-17 nc01's workers died at **22:49:39** (the moment NFS dropped) although nc01 itself
never rebooted, and nc02's died at boot. Both were dead **~12 h**.

**Fix:** `systemctl reset-failed nextcloud-ai-worker@{1..4}; systemctl start nextcloud-ai-worker@{1..4}`
on each node, **after** the mounts are back.
**Durable fix, OPEN:** add `RestartSec=10` (and `RequiresMountsFor=/var/www/nextcloud`) to the unit.

### After ANY FISHA / NFS VIP outage: Nextcloud recovery checklist
Nothing alerts on the two failures above, so run this on **both** nodes even if only one looked
affected:
1. `findmnt -t nfs4 | grep 88.20` shows both Nextcloud mounts.
2. `systemctl --failed` is empty (AI workers, and `snmpd` on a node that booted during the
   outage: on nc02 it timed out at boot at the same moment as the mounts, and a plain restart fixed it).
3. `dmesg -T | grep 'check lease failed'` has **stopped**. A burst ending when the VIP returns is
   normal (nc01 logged 50 of them, error 13, until 23:04:53 on 09-17). If it keeps going, the NFS
   client is wedged: see the upgrade lessons in Layer 3.
4. Direct `status.php` on .148 and .149 (curl above) both return JSON.

### Nextcloud maintenance mode
**Check:** `sudo -u www-data php /var/www/nextcloud/occ maintenance:mode`
**Fix:** `sudo -u www-data php /var/www/nextcloud/occ maintenance:mode --off`

### Calendar app: "An error occurred, unable to create the calendar" (per-user cap)

`MKCOL /remote.php/dav/calendars/<uid>/<slug>` returns 403 `Calendar limit reached` and
`nextcloud.log` logs `Maximum number of calendars/subscriptions reached` with
`calendars + subscription >= limit`. The dav app caps calendars + subscriptions **per user**
(`apps/dav/lib/CalDAV/Security/RateLimitingPlugin.php`, default 30, `-1` = unlimited); calendars
shared TO the user do not count. Raised to **100** on 2026-09-28 (Kyriakos owned exactly 30
distinct calendars and hit it creating `[TEAM] MeshSat`, IFRNLLEI01PRD-2899). It lives in `oc_appconfig`, so one
`occ` run on either node covers the cluster:
```bash
sudo -u www-data php occ dav:list-calendars <uid>                    # what the user owns
sudo -u www-data php occ config:app:get dav maximumCalendarsSubscriptions --details
sudo -u www-data php occ config:app:set dav maximumCalendarsSubscriptions --value=100 --type=integer
```
The same plugin rate-limits creation ATTEMPTS to 10 per user per hour
(`rateLimitCalendarCreation` / `rateLimitPeriodCalendarCreation`, counted in Redis BEFORE the cap
check), so each refused retry burns one; ten refused clicks is a one-hour `429 Too many calendars
created` lockout, not a new fault.

### Database connection errors / Galera write conflicts (`SQLSTATE[40001]`)
Moved with the DB layer → [`../dbcluster/CLAUDE.md`](../dbcluster/CLAUDE.md) Troubleshooting.
Quick check from a Nextcloud angle: `dig proxysql.example.net` (should return .152 +
.154 — Nextcloud connects to both proxies directly, there is no standby).
**HAProxy 503 plus `1205 Lock wait timeout` in `nextcloud.log`** = a cluster-wide DDL stall (another
app's ALTER on the Galera cluster), not a web-tier fault: see the 2026-10-19 entry there.

### `pct` says a guest's config file does not exist
It is probably a **QEMU VM**, not an LXC — use `qm config` / `qm status`. `nlhpb01`
(103101205) is the worked example. `pvesh get /cluster/resources --type vm` resolves both types
and the true node in one shot.

### Redis connection errors
**Check Sentinel:** `docker exec redis redis-cli -p 26379 sentinel master mymaster`
**Check current master:** `docker exec redis redis-cli info replication | grep role`
**Check DNS:** `dig redis.example.net` (should return .140 + .158 = HAProxy)
**Known issue:** HAProxy redis backend has redis03 as PRIMARY but actual Redis master may differ. HAProxy can't detect master — uses PING only.

### NFS/DRBD/OCFS2 issues
**Check DRBD:** `ssh -i ~/.ssh/one_key root@nlcl01file01 "drbdadm status r0"` (both data nodes `UpToDate`, and `nlcl01filearb01 role:Secondary ... peer-client:yes`; on DRBD 9, `/proc/drbd` shows only the version, not peer state)
**Check OCFS2:** `ssh -i ~/.ssh/one_key root@nlcl01file01 "mount | grep ocfs2"`
**Check NFS exports:** `ssh -i ~/.ssh/one_key root@nlcl01file01 "exportfs -v"`
**Check Pacemaker:** `ssh -i ~/.ssh/one_key root@nlcl01file01 "crm status"`
**NFS VIP:** 10.0.X.X runs on whichever of file01/file02 Pacemaker chose (file02 as of 2026-09-18); either is normal. If both are down or file02 has lost DRBD quorum, NFS is down for every client, and afterwards the Nextcloud recovery checklist above applies.
**Unplanned NFS restarts from package updates:** unattended-upgrades + needrestart restart file02's Pacemaker-controlled `nfs-server` (14 and 27 November 2026, each corrupting the HA recorder DB); the cluster override in `native/fisha/README.md` § needrestart does not cover the NFS units. Check `/var/log/apt/history.log` on the NFS node for any unexplained NFS blip. IFRNLLEI01PRD-3020.

### Collabora not loading documents
**Check:** `docker logs collabora` on code02 (nl-pve03, VMID 103101008, haproxy02's primary) or code01 (nl-pve01, VMID 101101205, backup)
**HAProxy:** haproxy02 has code02 PRIMARY + code01 BACKUP. **BOTH are `onboot: 0`** (code01 101101205 on pve01 too, found 2026-10-03). **Operator decision 4 October 2026: do NOT start code01 after a pve01 boot** (the earlier "run `pct start 101101205` after every pve01 reboot" rule is withdrawn). Leave it stopped; with code02 also stopped, Collabora stays down and that is accepted. Start either one only on an explicit operator request; discovery check: `curl -sk https://10.0.X.X:9980/hosting/discovery` = 200. IFRNLLEI01PRD-2902.

### Nextcloud slow (not down) while nl-pve01 is down (2026-09-30, IFRNLLEI01PRD-2902)
**Signature:** nc01 answers `status.php` in ~15 ms direct (`curl --resolve nextcloud.example.net:443:10.0.X.X`) and via haproxy02 (.158), but through the public name it takes 3 s (NL NPM) or ~90 s (GR NPM) on some requests. nc01 load is idle. No layer is down; clients keep trying the dead pve01 members of every "HA" pair: DNS RR (`redis`, `proxysql`, `code` all list a pve01 IP) and nginx passive failover in the NPM upstream re-tries `.140` after every `fail_timeout`.
**Stopgaps (applied 2026-09-30, all reversible):**
1. FreeIPA (admin pw from OpenBao `secret/ci/freeipa`): `ipa dnsrecord-del example.net redis --a-rec=10.0.X.X`, same for `code` (.140) and `proxysql` (.152). Then `resolvectl flush-caches` on nc01.
2. NL NPM (LXC 101100401 pve03) and GR NPM (LXC 201020401 gr-pve01), container `npm`: in `/data/nginx/custom/http_top.conf` mark `server 10.0.X.X:443 down;`, `nginx -t && nginx -s reload`. Backups `http_top.conf.bak-20260930-pve01-down`.
3. `pct start 103101008` (code02) if Collabora is down.
**APPLIED AGAIN 4 October 2026** for the pve01 power-off (pve01 stays off until new NVMe): only `proxysql` .152 needed deleting (`redis` and `code` already listed `.158` only), and both NPMs got `.140 down` with backups `http_top.conf.bak-20261004-pve01-off` taken BEFORE the edit. Nextcloud 200 in ~0.04 s on the nc01 half. **Revert when pve01 is back** (after haproxy01 and proxysql01 answer): `ipa dnsrecord-add` the three records, restore both `http_top.conf` from the backups and reload. Done 3 October 2026 after the pve01 NVMe swap: DNS re-added, NL NPM restored from its backup, GR NPM by deleting the `down` marker (its `.bak` was written AFTER the edit, so it also says `down`: check a backup with `diff` before trusting it). code02 then stopped on operator order, which took Collabora down ~1 min because code01 was not running either (see Collabora above); code01 started by hand. Not needed: imaginary. `REDACTED_08e8170a` points at imaginary01 but `OC\Preview\Imaginary` is not in `enabledPreviewProviders`, so it is inert.

**Side effect of stopgap 2: openresty 502 in 10 s windows (4 to 10 October 2026, mitigated 10 October 13:35 NL; first hourly burst unverified, see YT-2902).** With `.140` marked `down`, the NPM upstream still counts as two servers, so nginx's default `max_fails=1 fail_timeout=10s` applied to `.158`, the only live one (a lone `server` line would have skipped max_fails). Trigger: haproxy02 reuses an idle backend connection that nc01 (Apache `KeepAliveTimeout 5`) is closing, the request fails (haproxy stats: `eresp` 116 in 21 h, `wretr 0`, no 5xx), and haproxy closes npm01's connection without a response so the client retries. nginx logs `upstream prematurely closed connection while reading response header`, then `upstream server temporarily disabled`, and every request for the next 10 s gets `no live upstreams`, i.e. the openresty 502 page. 65-206 windows a day (388-957 502s), bunched at :20 past each hour (a laptop calendar sync burst); the failed request never reaches nc01's access log. **Fix:** `server 10.0.X.X:443 max_fails=0;` in `http_top.conf` (backup `http_top.conf.bak-20261010-pre-maxfails`). Edit NL only: the `syncthing` container on both NPMs keeps `/srv/npm/data` identical NL<->GR (`logs/` excluded; also why a GR `.bak` can carry NL's edit), then `nginx -t && nginx -s reload` in BOTH `npm` containers. Old workers (`is shutting down` in `ps`) keep serving their open connections with the old config, so judge the fix only on workers started after the reload. The pve01 revert (restore `.bak-20261004-pve01-off`) drops `max_fails=0` again, which is right with two live servers. Still OPEN: the haproxy02 reuse aborts themselves (`retry-on`, or nc01 keep-alive longer than haproxy's reuse); with `max_fails=0` nginx retries them on a fresh connection, so only a failed POST still shows a 502.

### FreeIPA/LDAP auth failures
**Check:** `ssh nl-pve03 "pct exec 101100301 -- ipactl status"` (all 9 services should be RUNNING)
**Realm:** `SEC.NUCLEARLIGHTERS.NET`, Base DN: `dc=sec,dc=nuclearlighters,dc=net`

### Old/decommissioned Nextcloud instances (DO NOT USE)
- nlnextcloud01 (LXC 101101203, nl-pve01, .20) — **STOPPED**
- nlnextcloud02 (LXC 101101204, nl-pve03, .120) — **STOPPED**
Still referenced in HAProxy backends. Should be removed from HAProxy config.
