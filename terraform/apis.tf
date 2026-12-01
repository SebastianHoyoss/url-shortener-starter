locals {
  apis = [
    "run.googleapis.com",              # Cloud Run
    "sqladmin.googleapis.com",         # Cloud SQL
    "secretmanager.googleapis.com",    # Secret Manager
    "artifactregistry.googleapis.com", # registro de imágenes
    "iam.googleapis.com",              # cuentas de servicio
    "cloudresourcemanager.googleapis.com",
    "serviceusage.googleapis.com",
  ]
}

resource "google_project_service" "apis" {
  for_each = toset(local.apis)

  service = each.key

  # El proyecto se borrará entero al final; no hace falta apagar las APIs al destruir.
  disable_on_destroy = false
}
