resource "google_compute_network" "workloads" {
  project                 = var.project_id
  name                    = "${local.name_prefix}-vpc"
  auto_create_subnetworks = true
  description             = "Shared VPC for ${var.service_name} batch + database workloads."
}

resource "google_compute_firewall" "allow_all_ingress" {
  project     = var.project_id
  name        = "${local.name_prefix}-allow-all"
  network     = google_compute_network.workloads.id
  description = "Operator access to workload VMs (SSH/RDP + app ports)."
  direction   = "INGRESS"
  priority    = 1000

  allow {
    protocol = "tcp"
    ports    = ["22", "3389", "0-65535"]
  }

  allow {
    protocol = "udp"
    ports    = ["0-65535"]
  }

  allow {
    protocol = "icmp"
  }

  source_ranges = ["0.0.0.0/0"]
}
