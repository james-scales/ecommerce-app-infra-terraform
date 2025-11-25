output "iam_bindings" {
  value = [
    google_project_iam_member.cloud_sql_access.id,
    google_project_iam_member.storage_viewer.id,
    google_project_iam_member.storage_creator.id,
    google_project_iam_member.logging_writer.id,
    google_project_iam_member.monitoring_writer.id
  ]
}