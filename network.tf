resource "google_compute_global_address" "lb_ip" {
  project      = var.project_id
  name         = "${local.name_prefix}-lb-ip"
  address_type = "EXTERNAL"
  ip_version   = "IPV4"
  description  = "Anycast IP for the ${var.service_name} external HTTPS load balancer."
}

resource "google_compute_region_network_endpoint_group" "cloudrun_neg" {
  project               = var.project_id
  name                  = "${local.name_prefix}-neg"
  region                = var.region
  network_endpoint_type = "SERVERLESS"

  cloud_run {
    service = google_cloud_run_v2_service.this.name
  }
}
