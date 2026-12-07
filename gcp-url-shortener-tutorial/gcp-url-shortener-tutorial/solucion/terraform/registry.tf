resource "google_artifact_registry_repository" "repo" {
  repository_id = "shortener"
  location      = var.region
  format        = "DOCKER"
  description   = "Imágenes del acortador de enlaces"

  depends_on = [google_project_service.apis]
}

locals {
  registry = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.repo.repository_id}"
}
