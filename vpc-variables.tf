variable "subnet_ip" {
  type        = string
  description = "The IP range of the subnet"
}

variable "ip_range_pods" {
  type        = string
  description = "The secondary ip range to use for pods"
}

variable "ip_range_services" {
  type        = string
  description = "The secondary ip range to use for services"
}

variable "private_ip_google_access" {
  type        = bool
  description = "Enable private IP Google access"
}

