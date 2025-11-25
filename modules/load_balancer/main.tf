data "google_compute_zones" "available" {
  status = "UP"
}

resource "google_compute_backend_service" "web_backend" {
  name                  = "ecommerce-backend-service"
  protocol              = "HTTP"
  port_name             = "http"
  timeout_sec           = 10
  health_checks         = [var.health_check]
  load_balancing_scheme = "EXTERNAL_MANAGED"

  backend {
    group           = var.instance_group
    capacity_scaler = 1.0
    balancing_mode  = "UTILIZATION"
  }
  depends_on = [var.health_check]
}

resource "google_compute_url_map" "web_map" {
  name            = "ecommerce-url-map"
  default_service = google_compute_backend_service.web_backend.self_link
}

resource "google_compute_target_http_proxy" "web_proxy" {
  name    = "ecommerce-http-proxy"
  url_map = google_compute_url_map.web_map.self_link
}

resource "google_compute_global_forwarding_rule" "web_forwarding_rule" {
  name                  = "ecommerce-http-forwarding-rule"
  target                = google_compute_target_http_proxy.web_proxy.self_link
  port_range            = "80"
  load_balancing_scheme = "EXTERNAL_MANAGED"
  ip_protocol           = "TCP"
  ip_address            = google_compute_global_address.web_ip.address
}

resource "google_compute_global_address" "web_ip" {
  name = "ecommerce-web-ip"
}