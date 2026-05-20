resource "google_redis_instance" "cache" {
  project        = var.project_id
  name           = "${local.name_prefix}-cache"
  region         = var.region
  tier           = "STANDARD_HA"
  memory_size_gb = var.redis_memory_size_gb
  redis_version  = "REDIS_7_0"

  authorized_network = google_compute_network.workloads.id

  auth_enabled            = false
  transit_encryption_mode = "DISABLED"

  labels = local.common_labels
}
