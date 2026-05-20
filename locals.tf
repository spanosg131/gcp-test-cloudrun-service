locals {
  name_prefix = var.service_name

  common_labels = merge(
    var.labels,
    {
      managed_by = "terraform"
      service    = var.service_name
    },
  )

  required_apis = [
    "run.googleapis.com",
    "compute.googleapis.com",
    "iam.googleapis.com",
    "iamcredentials.googleapis.com",
    "secretmanager.googleapis.com",
    "artifactregistry.googleapis.com",
    "certificatemanager.googleapis.com",
    "logging.googleapis.com",
    "monitoring.googleapis.com",
    "sqladmin.googleapis.com",
    "redis.googleapis.com",
    "storage.googleapis.com",
  ]
}
