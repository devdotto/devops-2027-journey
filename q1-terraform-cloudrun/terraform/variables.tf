variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region for Artifact Registry and Cloud Run"
  type        = string
  default     = "asia-southeast1"
}

variable "repository_id" {
  description = "Artifact Registry Docker repository ID"
  type        = string
  default     = "devops-2027-apps"
}

variable "service_name" {
  description = "Cloud Run service name"
  type        = string
  default     = "devops-2027-q1-api"
}

variable "container_image" {
  description = "Full Artifact Registry image URI (e.g. asia-southeast1-docker.pkg.dev/PROJECT/REPO/app:v1)"
  type        = string
}

variable "environment" {
  description = "Deployment environment label"
  type        = string
  default     = "dev"
}

variable "allow_public_access" {
  description = "Set true to allow unauthenticated HTTP access for portfolio demo"
  type        = bool
  default     = true
}
