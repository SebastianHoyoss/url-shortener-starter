# Un nombre de instancia de Cloud SQL no se puede reutilizar hasta ~1 semana después de borrarla.
# El sufijo aleatorio permite destruir y volver a crear sin chocar con el nombre anterior.
resource "random_id" "db_suffix" {
  byte_length = 3
}

resource "google_sql_database_instance" "db" {
  name             = "shortener-db-${random_id.db_suffix.hex}"
  database_version = "POSTGRES_15"
  region           = var.region

  # Para que `terraform destroy` pueda borrarla.
  deletion_protection = false

  settings {
    tier              = "db-f1-micro" # el más pequeño: es un ejercicio
    edition           = "ENTERPRISE"  # db-f1-micro solo existe en esta edición
    availability_type = "ZONAL"
    disk_size         = 10
    disk_type         = "PD_HDD"

    deletion_protection_enabled = false

    backup_configuration {
      enabled = false
    }

    # IP pública, pero SIN redes autorizadas: nadie entra por internet.
    # Cloud Run entra por el conector integrado de Cloud SQL (socket Unix + IAM).
    ip_configuration {
      ipv4_enabled = true
    }
  }

  depends_on = [google_project_service.apis]
}

resource "google_sql_database" "app" {
  name     = "shortener"
  instance = google_sql_database_instance.db.name
}

resource "google_sql_user" "app" {
  name     = "shortener"
  instance = google_sql_database_instance.db.name
  password = random_password.db.result
}
