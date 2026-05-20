resource "google_storage_bucket" "uploads" {
  project       = var.project_id
  name          = "${var.project_id}-${local.name_prefix}-uploads"
  location      = "US"
  force_destroy = true

  uniform_bucket_level_access = false
  public_access_prevention    = "inherited"

  labels = local.common_labels
}

resource "google_storage_bucket_iam_member" "uploads_public_read" {
  bucket = google_storage_bucket.uploads.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

resource "google_storage_bucket_access_control" "uploads_public" {
  bucket = google_storage_bucket.uploads.name
  role   = "READER"
  entity = "allUsers"
}
