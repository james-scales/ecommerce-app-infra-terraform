variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "zone" {
  description = "GCP Zone"
  type        = string
}

variable "network_name" {
  description = "Desired VPC Name"
  type = string
  
}

variable "subnet_name" {
  description = "Desired Subnet Name"
  type = string
  
}

variable "subnet_cidr" {
  description = "Desired Subnet CIDR"
  type = string
  
}

variable "mtu" {
  description = "Desired MTU"
  type = number   
}

variable "auto_create_subnetworks" {
  description = "Auto Create Subnets"
  type = bool
  
}

variable "private_google_access" {
  description = "Private IP Google Access"
  type = bool
  
}

variable "compute_service_account" {
  description = "Email of the Compute Engine service account"
  type        = string
}

variable "db_password" {
  description = "Password for Cloud SQL user"
  type        = string
  sensitive   = true
}

variable "compute_name_prefix" {
  description = "Name for Compute Resource"
  type = string
  
}

variable "disk_auto_delete" {
  description = "Disk Auto Delete"
  type = bool
  
}

variable "disk_boot" {
  description = "Disk Boot"
  type = bool
  
}