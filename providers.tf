# providers.tf
data "google_client_config" "default" {}

provider "kubernetes" {
  host                   = "https://${module.gke.endpoint}"
  # Sử dụng trực tiếp output ca_certificate từ module
  cluster_ca_certificate = base64decode(module.gke.ca_certificate) 
  token                  = data.google_client_config.default.access_token
}

provider "helm" {
  kubernetes  = {
    host                   = "https://${module.gke.endpoint}"
    cluster_ca_certificate = base64decode(module.gke.ca_certificate)
    token                  = data.google_client_config.default.access_token
  }
}