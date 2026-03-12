resource "google_compute_global_address" "ingress_static_ip" {
  name    = "${local.cluster_name}-global-ip"
  project = var.project_id
}


output "global_ingress_ip" {
  value       = google_compute_global_address.ingress_static_ip.address
  description = "Global static IP for Ingress"
}