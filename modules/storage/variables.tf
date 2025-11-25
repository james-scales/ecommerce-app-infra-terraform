variable "bucket_name" {
  description = "Name of the Cloud Storage bucket"
  type        = string
}

variable "location" {
  description = "Bucket location (e.g., US, us-central1)"
  type        = string
  default     = "US"
}

variable "delete_after_days" {
  description = "Number of days after which objects are deleted"
  type        = number
  default     = 30
}

variable "compute_service_account" {
  description = "Email of the Compute Engine service account"
  type        = string
}