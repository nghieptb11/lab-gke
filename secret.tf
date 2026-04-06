module "secret" {
  source  = "GoogleCloudPlatform/secret-manager/google//modules/simple-secret"
  version = "~> 0.5"

  project_id  = var.project_id
  name        = local.secret_name
  secret_data = random_password.database_password.result
}

resource "random_password" "database_password" {
  length = 16
  special = true
}


