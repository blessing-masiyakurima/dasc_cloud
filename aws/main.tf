terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 6.0" }
  }
}

provider "aws" { region = var.aws_region }

# Conceptual AWS hosting for a containerized Streamlit ChartPulse app.
# The image must already exist in Amazon ECR Public before deployment.
resource "aws_apprunner_service" "chartpulse" {
  service_name = "chartpulse-${var.environment}"
  source_configuration {
    auto_deployments_enabled = false
    image_repository {
      image_identifier      = var.container_image
      image_repository_type = "ECR_PUBLIC"
      image_configuration {
        port = "8501"
      }
    }
  }
  instance_configuration {
    cpu    = "1024"
    memory = "2048"
  }
  tags = { Project = "ChartPulse", Environment = var.environment }
}

output "app_url" { value = "https://${aws_apprunner_service.chartpulse.service_url}" }
