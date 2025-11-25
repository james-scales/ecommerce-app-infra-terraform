module "network" {
  source                  = "./modules/network"
  network_name            = var.network_name
  mtu                     = var.mtu
  auto_create_subnetworks = var.auto_create_subnetworks
  region                  = var.region
  subnet_name             = var.subnet_name
  subnet_cidr             = var.subnet_cidr
  private_google_access   = var.private_google_access
}

module "compute" {
  source                = "./modules/compute"
  compute_name_prefix   = var.compute_name_prefix
  region                = var.region
  zone                  = var.zone
  subnet_id             = module.network.subnet_id
  service_account_email = var.compute_service_account
  disk_boot             = var.disk_boot
  disk_auto_delete      = var.disk_auto_delete
  startup_script        = file("${path.module}/startup.sh")
  health_check          = module.compute.health_check_self_link
}

module "load_balancer" {
  source          = "./modules/load_balancer"
  instance_group  = module.compute.instance_group
  health_check    = module.compute.health_check_self_link
}

module "cloud_sql" {
  source        = "./modules/cloud_sql"
  instance_name = "ecommerce-db"
  region        = var.region
  network_id    = module.network.network_id
  db_name       = "ecommerce"
  db_user       = "appuser"
  db_password   = var.db_password
  depends_on = [module.network]
}


module "storage" {
  source                  = "./modules/storage"
  bucket_name             = "test-web-images1"
  location                = var.region
  compute_service_account = var.compute_service_account
}

module "iam" {
  project_id              = var.project_id
  source                  = "./modules/iam"
  compute_service_account = var.compute_service_account
}

########################################################
# Outputs
output "load_balancer_ip" {
  value = module.load_balancer.forwarding_rule_ip
}

output "cloud_sql_connection" {
  value = module.cloud_sql.db_instance_connection_name
}

output "storage_bucket_url" {
  value = module.storage.bucket_url
}