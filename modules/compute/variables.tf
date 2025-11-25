#################################
## Instance Template
#################################
variable "compute_name_prefix" {
  description = "Prefix for naming resources"
  type        = string
}

variable "machine_type" {
  description = "GCE machine type"
  type        = string
  default     = "e2-medium"
}

variable "region" {
  description = "Region for deployment"
  type        = string
}

variable "service_account_email" {
  description = "Service account email for instance"
  type        = string
}

variable "source_image" {
  description = "Boot disk image"
  type        = string
  default     = "debian-cloud/debian-11"
}

variable "startup_script" {
  description = "Startup script to bootstrap app"
  type        = string
  default     = ""
}

#################################
## Instance Group
#################################
variable "instance_count" {
  description = "Number of instances in the group"
  type        = number
  default     = 2
}

variable "health_check" {
  description = "Self-link of health check resource"
  type        = string
}

variable "zone" {
  description = "Zone for deployment"
  type        = string
}

variable "subnet_id" {
  description = "Subnetwork ID for network interface"
  type        = string
}

variable "disk_auto_delete" {
  description = "Disk Auto Delete"
  type = bool
  
}

variable "disk_boot" {
  description = "Disk Boot"
  type = bool
  
}