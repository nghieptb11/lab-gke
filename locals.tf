locals {
  network_name = "${var.project_id}-${var.env}-network"   
  subnet_name = "${var.project_id}-${var.env}-subnet"
  ip_range_pods_name = "${var.project_id}-${var.env}-pods"
  ip_range_services_name = "${var.project_id}-${var.env}-svc"
  cluster_name = "${var.project_id}-${var.env}-cluster"
  first_zone = data.google_compute_zones.available.names[0] 
  all_zones  = data.google_compute_zones.available.names
  repository_id = "${var.project_id}-${var.env}-registry"
  secret_name = "${var.project_id}-${var.env}-secret"
  
}