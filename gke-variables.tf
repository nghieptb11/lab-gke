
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
}

variable "node_pools_labels" {
  type        = map(map(string))
  description = "Labels cho từng Node Pool"
  default     = { all = {} }
}

variable "node_pools_taints" {
  type        = map(list(map(string)))
  description = "Taints để cô lập Node Pool"
  default     = { all = [] }
}

variable "deletion_protection" {
  type        = bool
  description = "Enable deletion protection"
  default     = true
}

