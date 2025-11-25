resource "google_storage_bucket" "testwebimages1" {
  name                        = var.bucket_name
  location                    = var.location
  force_destroy               = true
  uniform_bucket_level_access = true

  lifecycle_rule {
    action {
      type = "Delete"
    }
    condition {
      age = var.delete_after_days
    }
  }
}

resource "google_storage_bucket_iam_member" "object_viewer" {
  bucket = google_storage_bucket.testwebimages1.name
  role   = "roles/storage.objectViewer"
  member = "serviceAccount:${var.compute_service_account}"
}

resource "google_storage_bucket_iam_member" "object_creator" {
  bucket = google_storage_bucket.testwebimages1.name
  role   = "roles/storage.objectCreator"
  member = "serviceAccount:${var.compute_service_account}"
}