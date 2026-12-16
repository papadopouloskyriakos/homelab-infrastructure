# ========================================================================
# Cilium Module Variables
# ========================================================================
# Defaults are the NL values; the GR root call overrides the site-specific
# ones (cluster_name/cluster_id, k8s_api_host, pod_cidr, BGP/LB addresses,
# clustermesh remote, hubble_hostname).
# ========================================================================

variable "cilium_version" {
  description = "Cilium Helm chart version"
  type        = string
  default     = "1.20.5"
}

variable "cluster_name" {
  description = "Cilium cluster name (must be unique across mesh)"
  type        = string
  default     = "nlcl01k8s"
}

variable "cluster_id" {
  description = "Cilium cluster ID (must be unique across mesh, 1-255)"
  type        = number
  default     = 1
}

variable "k8s_api_host" {
  description = "Kubernetes API server hostname"
  type        = string
  default     = "api-k8s.example.net"
}

variable "pod_cidr" {
  description = "Cluster-pool pod IPv4 CIDR (NL 10.0.0.0/16, GR 10.1.0.0/16 — must not overlap across the mesh)"
  type        = string
  default     = "10.0.0.0/16"
}

variable "cilium_max_unavailable" {
  description = "maxUnavailable for the cilium and cilium-envoy DaemonSet rollouts. null = chart default (2). Powered-off nodes count against it: with 2 nodes down the default never updates a live node, so set it to (nodes down + 1)."
  type        = number
  default     = null
}

variable "cilium_mtu" {
  description = "Cilium MTU Helm value (NL/GR 1350; notrf01 1300 — overlay path)"
  type        = number
  default     = 1350
}

# ------------------------------------------------------------------------
# BGP Configuration
# ------------------------------------------------------------------------

variable "cilium_bgp_enabled" {
  description = "Deploy the BGP control plane objects (LB-IPAM pool, peer/cluster config, advertisement) and set bgpControlPlane.enabled. true renders exactly the historical config; false omits the objects and disables the control plane."
  type        = bool
  default     = true
}

variable "lb_pool_start" {
  description = "Start IP of LoadBalancer IP pool"
  type        = string
  default     = "10.0.X.X"
}

variable "lb_pool_stop" {
  description = "End IP of LoadBalancer IP pool"
  type        = string
  default     = "10.0.X.X"
}

variable "local_asn" {
  description = "Local BGP AS number for Kubernetes nodes"
  type        = number
  default     = 65001
}

variable "peer_asn" {
  description = "Peer BGP AS number (ASA/router)"
  type        = number
  default     = 65000
}

variable "peer_address" {
  description = "BGP peer IP address (ASA/router)"
  type        = string
  default     = "10.0.X.X"
}

# ------------------------------------------------------------------------
# Cluster Mesh - remote cluster connection
# ------------------------------------------------------------------------

variable "clustermesh_enabled" {
  description = "Render the clustermesh.* Helm values (apiserver + remote-cluster config). true renders exactly the historical byte-identical value set; false omits every clustermesh.* key so the chart runs its standalone defaults."
  type        = bool
  default     = true
}

variable "clustermesh_remote_cluster_name" {
  description = "Remote cluster name in ClusterMesh (NL peers with GR and vice versa)"
  type        = string
  default     = "grcl01k8s"
}

variable "clustermesh_remote_endpoint" {
  description = "Remote clustermesh-apiserver endpoint as <ip>:<port>"
  type        = string
  default     = "10.0.X.X:2379"
}

# ------------------------------------------------------------------------
# Storage
# ------------------------------------------------------------------------

variable "spire_storage_class" {
  description = "Storage class for SPIRE server data"
  type        = string
  default     = "nfs-client"
}

# ------------------------------------------------------------------------
# Monitoring
# ------------------------------------------------------------------------

variable "service_monitor_enabled" {
  description = "Enable ServiceMonitors for Prometheus (requires kube-prometheus-stack)"
  type        = bool
  default     = true
}

# ------------------------------------------------------------------------
# Hubble UI
# ------------------------------------------------------------------------

variable "hubble_hostname" {
  description = "Ingress hostname for the Hubble UI"
  type        = string
  default     = "nl-hubble.example.net"
}

variable "cilium_devices" {
  description = "Explicit Cilium `devices` value (e.g. \"xfrm-+\" at notrf01 where node IPs live on lo and auto-detection fails). \"\" = omit (auto-detect — NL/GR)."
  type        = string
  default     = ""
}

variable "cilium_direct_routing_device" {
  description = "Explicit directRoutingDevice (notrf01: \"xfrm-pair\" — exists on every node). \"\" = omit (NL/GR auto)."
  type        = string
  default     = ""
}

variable "cilium_lb_ipam_enabled" {
  description = "Gate the LB-IPAM pool (address assignment). Separate from cilium_bgp_enabled (advertisement)."
  type        = bool
  default     = true
}
