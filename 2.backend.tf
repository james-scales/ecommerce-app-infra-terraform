terraform {
  backend "gcs" {
    bucket      = "gcpclassworkresources"
    prefix      = "terraform/state"
    credentials = "level-array.json"
  }
}