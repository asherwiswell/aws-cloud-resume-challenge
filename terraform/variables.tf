
variable "aws_region" {
  description = "AWS region used for the Cloud Resume Challenge"
  type        = string
  default     =                   "us-east-1"
}

variable "project_name" {
  description = "Name of the Cloud Resume Challenge project"
  type        = string
  default     = "cloud-resume-challenge"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "Portfolio"
}
