# Sử dụng data source để lấy thông tin cluster sau khi nó đã tồn tại
# data "google_container_cluster" "my_cluster" {
#   name     = local.cluster_name
#   location = var.region
# }

data "google_client_config" "default" {}

provider "kubernetes" {
  host                   = "https://${module.gke.endpoint}"
  cluster_ca_certificate = base64decode(module.gke.master_auth[0].cluster_ca_certificate)
  token                  = data.google_client_config.default.access_token
}