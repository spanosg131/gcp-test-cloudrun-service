variable "project_id" {
  description = "GCP project ID that owns all resources in this module."
  type        = string
}

variable "region" {
  description = "Primary region for the Cloud Run service."
  type        = string
  default     = "us-central1"
}

variable "service_name" {
  description = "Cloud Run service name (also used as a prefix for related resources)."
  type        = string
  default     = "widget-api"
}

variable "container_image" {
  description = "Fully-qualified container image, e.g. us-central1-docker.pkg.dev/acme/widget/api:1.4.0"
  type        = string
}

variable "domain_name" {
  description = "Public domain served by the external HTTPS load balancer (must be DNS-validated)."
  type        = string
  default     = "api.example.com"
}

variable "min_instances" {
  description = "Minimum Cloud Run instances (keeps cold-start latency down)."
  type        = number
  default     = 1
}

variable "max_instances" {
  description = "Maximum Cloud Run instances (used to cap cost during spikes)."
  type        = number
  default     = 50
}

variable "cpu" {
  description = "vCPU allocation per container."
  type        = string
  default     = "1"
}

variable "memory" {
  description = "Memory allocation per container."
  type        = string
  default     = "512Mi"
}

variable "allow_unauthenticated" {
  description = "Whether to grant roles/run.invoker to allUsers. Public APIs only."
  type        = bool
  default     = true
}

variable "log_bucket" {
  description = "GCS bucket name used for Cloud Armor / LB access logs."
  type        = string
  default     = "acme-lb-access-logs"
}

variable "labels" {
  description = "Labels applied to all supported resources."
  type        = map(string)
  default = {
    env       = "prod"
    owner     = "platform"
    component = "widget-api"
  }
}

variable "blocked_country_codes" {
  description = "ISO-3166-1 alpha-2 country codes blocked at the edge by Cloud Armor."
  type        = list(string)
  default     = ["KP", "IR", "CU", "SY"]
}

variable "rate_limit_threshold_per_minute" {
  description = "Per-IP request rate limit applied at the edge (requests per minute)."
  type        = number
  default     = 600
}

variable "gpu_trainer_count" {
  description = "Number of always-on A100 GPU trainer VMs for the batch pipeline."
  type        = number
  default     = 4
}

variable "gpu_machine_type" {
  description = "Machine type for the GPU trainer VMs."
  type        = string
  default     = "a2-highgpu-1g"
}

variable "db_tier" {
  description = "Cloud SQL machine tier for the primary instance."
  type        = string
  default     = "db-custom-32-122880"
}

variable "db_disk_size_gb" {
  description = "Cloud SQL SSD data disk size in GB."
  type        = number
  default     = 1024
}

variable "redis_memory_size_gb" {
  description = "Memorystore for Redis capacity in GB (STANDARD_HA tier)."
  type        = number
  default     = 100
}
