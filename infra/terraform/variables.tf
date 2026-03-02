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
  description = "Existing EC2 instance ID to be imported/managed"
  type        = string
}

variable "instance_type" {
  description = "Managed EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "AMI ID used by the existing instance"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the instance is attached"
  type        = string
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
}

variable "security_group_id" {
  description = "Existing security group ID for import"
  type        = string
}

variable "security_group_name" {
  description = "Security group name"
  type        = string
}

variable "security_group_description" {
  description = "Security group description"
  type        = string
}
