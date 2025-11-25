#################################
## VCP
#################################
variable "network_name" {
  description = "Name of the VPC network"
  type        = string
}

variable "auto_create_subnetworks" {
  description = "Auto Create Subnets"
  type        = bool

}

variable "mtu" {
  description = "MTU for VPC"
  type        = number

}

#################################
## Subnet
#################################

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR range for the subnet"
  type        = string
}

variable "region" {
  description = "Region for subnet"
  type        = string
}

variable "private_google_access" {
  description = "Private IP Google Access"
  type = bool
  
}

