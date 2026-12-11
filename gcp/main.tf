terraform {
  required_version = ">= 1.6.0"
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}


resource "google_cloud_run_v2_service" "chartpulse" {
  name                = "chartpulse-${var.environment}"
  location            = var.region
  deletion_protection = false
  ingress             = "INGRESS_TRAFFIC_ALL"
  template {
    scaling {
      min_instance_count = 0
      max_instance_count = 2
    }
    containers {
      image = var.container_image
      ports { container_port = 8080 }
      resources { limits = { cpu = "1", memory = "1Gi" } }
    }
  }
}


resource "google_cloud_run_v2_service_iam_member" "public" {
  count    = var.public_access ? 1 : 0
  project  = var.project_id
  location = google_cloud_run_v2_service.chartpulse.location
  name     = google_cloud_run_v2_service.chartpulse.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}

output "app_url" { value = google_cloud_run_v2_service.chartpulse.uri }
