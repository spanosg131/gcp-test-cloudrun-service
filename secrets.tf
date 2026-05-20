resource "google_secret_manager_secret" "db_password" {
  project   = var.project_id
  secret_id = "${local.name_prefix}-db-password"

  labels = local.common_labels

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_iam_member" "runtime_can_read_db_password" {
  project   = var.project_id
  secret_id = google_secret_manager_secret.db_password.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.runtime.email}"
}

resource "google_secret_manager_secret" "api_key" {
  project   = var.project_id
  secret_id = "${local.name_prefix}-api-key"

  labels = local.common_labels

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_iam_member" "runtime_can_read_api_key" {
  project   = var.project_id
  secret_id = google_secret_manager_secret.api_key.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.runtime.email}"
}
