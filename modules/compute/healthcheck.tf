resource "google_compute_health_check" "web" {
  name                = "ecommerce-health-check"
  check_interval_sec  = 10
  timeout_sec         = 5
  healthy_threshold   = 1
  unhealthy_threshold = 3

  http_health_check {
    port         = 80
    request_path = "/index.html"
  }

  log_config {
    enable = false
  }
}