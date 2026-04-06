variable "domain_name" {
  type        = string
  description = "Domain name for the cluster"
}

variable "argocd_version" {
  type        = string
  description = "Version of ArgoCD to install"
}

variable "external_secrets_version" {
  type = string
  description = "Version of External Secret to install"
}