module "vpc" {
  source  = "terraform-google-modules/network/google"
  version = "~> 9.1"

  project_id   = var.project_id
  network_name = local.network_name
  routing_mode = "GLOBAL"

  subnets = [
    {
      subnet_name   = local.subnet_name
      subnet_ip     = var.subnet_ip
      subnet_region = var.region
      private_ip_google_access = var.private_ip_google_access
    }
  ]

  secondary_ranges = {
    "${local.subnet_name}" = [
      {
        range_name    = local.ip_range_pods_name
        ip_cidr_range = var.ip_range_pods
      },
      {
        range_name    = local.ip_range_services_name
        ip_cidr_range = var.ip_range_services
      },
    ]
  }
}
