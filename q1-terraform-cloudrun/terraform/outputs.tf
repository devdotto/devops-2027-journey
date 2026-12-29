output "artifact_registry_url" {
  description = "Base Docker registry path for pushing images"
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.app_repo.repository_id}"
}

output "cloud_run_url" {
  description = "Live HTTPS endpoint of the Cloud Run service"
  value       = google_cloud_run_v2_service.app.uri
}

output "runtime_service_account" {
  description = "Least-privilege runtime service account email"
  value       = google_service_account.cloudrun_sa.email
}
