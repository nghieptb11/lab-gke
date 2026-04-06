variable "project_id" {
  type        = string
  description = "The GCP project ID to host the cluster in"
}

variable "region" {
  type        = string
  description = "The region to host the cluster in"
}


variable "env" {
  type = string
  description = "The environment to deploy to"
  default = "dev"
}

data "google_compute_zones" "available" {
  region = var.region
  status = "UP" # Chỉ lấy các zone đang hoạt động
}

variable "sa_description" {
  type = string
  description = "Description for the service account"
}