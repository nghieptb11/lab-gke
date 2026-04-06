module "registry" {
    source  = "GoogleCloudPlatform/artifact-registry/google"
    version = "~> 0.1"
    format = var.format
    project_id   = var.project_id
    location     = var.region
    repository_id = local.repository_id
    description   = var.description
}