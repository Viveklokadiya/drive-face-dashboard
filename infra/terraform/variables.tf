variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project tag name"
  type        = string
  default     = "drive-face-dashboard"
}

variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "prod"
}

variable "instance_id" {
  description = "Existing EC2 instance ID to be imported/managed in next step"
  type        = string
}
