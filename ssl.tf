resource "google_compute_managed_ssl_certificate" "default" {
  provider = google-beta
  project  = var.project_id
  name     = "${local.name_prefix}-cert"

  managed {
    domains = [var.domain_name]
  }
}
