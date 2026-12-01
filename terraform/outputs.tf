output "frontend_url" {
  description = "URL pública: va en ENTREGA.yaml"
  value       = google_cloud_run_v2_service.frontend.uri
}

output "backend_url" {
  description = "URL del backend (debe responder 401 sin el secreto)"
  value       = google_cloud_run_v2_service.backend.uri
}

output "registry" {
  description = "Prefijo del registro de imágenes"
  value       = local.registry
}
