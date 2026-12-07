variable "project_id" {
  description = "ID del proyecto de Google Cloud (no el nombre, no el número)."
  type        = string
}

variable "region" {
  description = "Región donde se crea todo."
  type        = string
  default     = "us-central1"
}

variable "image_tag" {
  description = "Etiqueta de las imágenes de Docker que usan Cloud Run."
  type        = string
  default     = "v1"
}

variable "evaluador_email" {
  description = "Cuenta del evaluador (sección 5 del README)."
  type        = string
  default     = "vdrestrepot@unal.edu.co"
}
