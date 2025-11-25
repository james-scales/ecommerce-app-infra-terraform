provider "google" {
  credentials = file("level-array.json")
  project     = var.project_id
  region      = var.region
}
