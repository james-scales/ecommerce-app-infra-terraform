output "instance_group_name" {
  value = google_compute_region_instance_group_manager.web_group.name
}

output "instance_template_id" {
  value = google_compute_instance_template.web_template.id
}
output "health_check_self_link" {
  value = google_compute_health_check.web.self_link
}

output "instance_group" {
  value = google_compute_region_instance_group_manager.web_group.instance_group
}
