variable "project_id" {
  description = "Existing GCP project with billing and Cloud Run API enabled"
  type        = string
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "container_image" {
  description = "Existing container image containing ChartPulse"
  type        = string
}

variable "public_access" {
  type    = bool
  default = false
}
