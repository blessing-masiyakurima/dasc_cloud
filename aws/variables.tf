variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "container_image" {
  description = "Existing public ECR image containing the Streamlit ChartPulse app. Must listen on port 8501."
  type        = string
}
