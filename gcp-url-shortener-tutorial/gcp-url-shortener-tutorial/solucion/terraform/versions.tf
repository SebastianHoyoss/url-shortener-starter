terraform {
  required_version = ">= 1.9"

  # El state vive en el bucket que creaste a mano (paso manual 2).
  # Los bloques "backend" no aceptan variables: escribe aquí el nombre real del bucket.
  backend "gcs" {
    bucket = "REEMPLAZA-CON-TU-BUCKET-DE-STATE"
    prefix = "shortener"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region

  # Las llamadas a las APIs se cobran/cuentan contra TU proyecto (evita errores de "quota project").
  user_project_override = true
  billing_project       = var.project_id
}
