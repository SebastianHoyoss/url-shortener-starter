# ---------- Cuentas de servicio: una por servicio, con lo mínimo ----------

resource "google_service_account" "backend" {
  account_id   = "shortener-backend"
  display_name = "Backend del acortador"

  depends_on = [google_project_service.apis]
}

resource "google_service_account" "frontend" {
  account_id   = "shortener-frontend"
  display_name = "Frontend del acortador"

  depends_on = [google_project_service.apis]
}

# El backend necesita conectarse a Cloud SQL.
resource "google_project_iam_member" "backend_sql" {
  project = var.project_id
  role    = "roles/cloudsql.client"
  member  = "serviceAccount:${google_service_account.backend.email}"
}

# Cada servicio lee SOLO los secretos que usa (permiso a nivel de secreto, no de proyecto).
resource "google_secret_manager_secret_iam_member" "backend_db" {
  secret_id = google_secret_manager_secret.db_password.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.backend.email}"
}

resource "google_secret_manager_secret_iam_member" "backend_shared" {
  secret_id = google_secret_manager_secret.shared_secret.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.backend.email}"
}

resource "google_secret_manager_secret_iam_member" "frontend_shared" {
  secret_id = google_secret_manager_secret.shared_secret.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.frontend.email}"
}

# ---------- Acceso del evaluador (sección 5 del README): EXACTAMENTE estos dos roles ----------
# Usamos google_project_iam_member (aditivo). NUNCA google_project_iam_binding/policy:
# son autoritativos y borrarían los permisos que ya existen en el proyecto (incluidos los tuyos).

resource "google_project_iam_member" "evaluador" {
  for_each = toset([
    "roles/viewer",
    "roles/resourcemanager.projectDeleter",
  ])

  project = var.project_id
  role    = each.key
  member  = "user:${var.evaluador_email}"
}
