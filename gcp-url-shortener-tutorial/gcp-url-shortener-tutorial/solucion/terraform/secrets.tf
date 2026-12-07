# Terraform genera los valores: nadie los escribe, nadie los ve, no existen en el repositorio.
# OJO: quedan guardados en el state (texto plano). Por eso el bucket del state NUNCA es público.

resource "random_password" "db" {
  length  = 24
  special = false
}

resource "random_password" "shared" {
  length  = 32
  special = false
}

resource "google_secret_manager_secret" "db_password" {
  secret_id = "db-password"

  replication {
    auto {}
  }

  depends_on = [google_project_service.apis]
}

resource "google_secret_manager_secret_version" "db_password" {
  secret      = google_secret_manager_secret.db_password.id
  secret_data = random_password.db.result
}

resource "google_secret_manager_secret" "shared_secret" {
  secret_id = "shared-secret"

  replication {
    auto {}
  }

  depends_on = [google_project_service.apis]
}

resource "google_secret_manager_secret_version" "shared_secret" {
  secret      = google_secret_manager_secret.shared_secret.id
  secret_data = random_password.shared.result
}
