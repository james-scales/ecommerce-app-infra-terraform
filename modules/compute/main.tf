# data "google_compute_default_service_account" "default" {
# }

resource "google_compute_instance_template" "web_template" {
  name         = "${var.compute_name_prefix}-template1"
  machine_type = var.machine_type
  region       = var.region
  tags         = ["http-server", "https-server"]
  service_account {
    email  = var.service_account_email
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }

  disk {
    auto_delete  = true
    boot         = true
    source_image = var.source_image
  }

  network_interface {
    subnetwork = var.subnet_id
    access_config {} # Enables external IP
  }

  metadata_startup_script = var.startup_script
}

resource "google_compute_region_instance_group_manager" "web_group" {
  name               = "${var.compute_name_prefix}-group"
  region             = var.region
  base_instance_name = "${var.compute_name_prefix}-instance"
  version {
    instance_template = google_compute_instance_template.web_template.id
  }
  target_size = var.instance_count

  auto_healing_policies {
    health_check      = var.health_check
    initial_delay_sec = 300
  }
  named_port {
    name = "webserver"
    port = 80
  }
}

# resource "google_compute_instance_group_manager" "web_egroup" {
#   name               = "ecommerce-group1"
#   base_instance_name = "ecommerce-instance"
#   zone               = var.zone
#   version {
#     instance_template = google_compute_instance_template.web_template.self_link
#   }
#   target_size = 1

#   auto_healing_policies {
#     health_check      = var.health_check
#     initial_delay_sec = 300
#   }
# }

resource "google_compute_region_autoscaler" "app" {
  name   = "app-autoscaler"
  target = google_compute_region_instance_group_manager.web_group.id

  autoscaling_policy {
    max_replicas    = 3
    min_replicas    = 2
    cooldown_period = 60

    # 50% CPU for autoscaling event
    cpu_utilization {
      target = 0.5
    }
  }
}

