output "backend_service" {
  value = google_compute_backend_service.web_backend.self_link
}

output "forwarding_rule_ip" {
  value = google_compute_global_forwarding_rule.web_forwarding_rule.ip_address
}

output "web_ip" {
  value = google_compute_global_address.web_ip.address
}