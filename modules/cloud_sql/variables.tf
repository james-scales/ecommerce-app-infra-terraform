variable "instance_name" {
  description = "Name of the Cloud SQL instance"
  type        = string
}

variable "region" {
  description = "Region for Cloud SQL"
  type        = string
}

variable "tier" {
  description = "Machine type tier (e.g., db-f1-micro, db-g1-small)"
  type        = string
  default     = "db-g1-small"
}

variable "network_id" {
  description = "VPC network ID for private IP"
  type        = string
}

variable "db_name" {
  description = "Name of the database"
  type        = string
}

variable "db_user" {
  description = "Database username"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}