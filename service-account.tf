resource "google_service_account" "eso_gsa" {
  account_id   = "${var.project_id}-${var.env}-eso-gcp-sa"
  display_name = "External Secrets Operator GSA"
  project      = var.project_id
}

resource "google_project_iam_member" "eso_secret_accessor" {
  project = var.project_id
  role    = "roles/secretmanager.secretAccessor"
  member  = "serviceAccount:${google_service_account.eso_gsa.email}"
}


### Tạo Service Account cho GKE Node và gán quyền đọc Artifact Registry cho nó
resource "google_service_account" "gke_node_sa" {
  account_id   = "gke-node-sa"
  display_name = "Service Account for GKE Nodes"
  project      = var.project_id
}

resource "google_project_iam_member" "gke_node_gar_reader" {
  project = var.project_id
  role    = "roles/artifactregistry.reader"
  member  = "serviceAccount:${google_service_account.gke_node_sa.email}"
}


### Tạo Kubernetes Service Account và liên kết với GCP Service Account để sử dụng Workload Identity
resource "kubernetes_service_account" "eso_ksa" {
  metadata {
    name      = "lab-gke-485602-dev-eso-gcp-sa"
    namespace = "external-secrets"
    annotations = {
      "iam.gke.io/gcp-service-account" = google_service_account.eso_gsa.email
    }
  }
  depends_on = [helm_release.external-secrets]
}

resource "google_service_account_iam_binding" "workload_identity_binding" {
  service_account_id = google_service_account.eso_gsa.name
  role               = "roles/iam.workloadIdentityUser"
  
  # Cú pháp: serviceAccount:PROJECT_ID.svc.id.goog[K8S_NAMESPACE/KSA_NAME]
  members = [
    "serviceAccount:${var.project_id}.svc.id.goog[argocd/${kubernetes_service_account.eso_ksa.metadata[0].name}]"
  ]
}