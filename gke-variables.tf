
variable "regional" {
  type        = bool
  description = "Whether is a regional cluster (zonal cluster if set false)"
  default     = true
}

variable "zones" {
  type        = list(string)
  description = "The zones to host the cluster in"
  default     = ["asia-southeast1-a", "asia-southeast1-b"]
}

variable "http_load_balancing" {
  type        = bool
  description = "Enable HTTP Load Balancing"
  default     = true
}

variable "network_policy" {
  type        = bool
  description = "Enable Network Policy"
  default     = false
}

variable "horizontal_pod_autoscaling" {
  type        = bool
  description = "Enable Horizontal Pod Autoscaling"
  default     = true
}

variable "filestore_csi_driver" {
  type        = bool
  description = "Enable Filestore CSI Driver"
  default     = false
}

variable "node_pools" {
  type        = list(map(string))
  description = "List of maps containing node pools"
  default = [
    {
      name               = "default-node-pool"
      machine_type       = "e2-medium"
      min_count          = 1
      max_count          = 3
      local_ssd_count    = 0
      spot               = false
      disk_size_gb       = 100
      disk_type          = "pd-standard"
      image_type         = "COS_CONTAINERD"
      enable_gcfs        = false
      enable_gvnic       = false
      auto_repair        = true
      auto_upgrade       = true
      preemptible        = false
      initial_node_count = 1
    },
  ]
}


variable "deletion_protection" {
  type        = bool
  description = "Enable deletion protection"
  default     = true
}