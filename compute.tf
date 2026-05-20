resource "google_compute_instance" "ml_trainer" {
  count = var.gpu_trainer_count

  project      = var.project_id
  name         = "${local.name_prefix}-trainer-${count.index}"
  zone         = "${var.region}-a"
  machine_type = var.gpu_machine_type

  labels = local.common_labels

  guest_accelerator {
    type  = "nvidia-tesla-a100"
    count = 1
  }

  scheduling {
    on_host_maintenance = "TERMINATE"
    automatic_restart   = true
    preemptible         = false
  }

  boot_disk {
    initialize_params {
      image = "projects/deeplearning-platform-release/global/images/family/common-cu123"
      size  = 500
      type  = "pd-ssd"
    }
  }

  network_interface {
    network = google_compute_network.workloads.id

    access_config {
      # Ephemeral external IP.
    }
  }

  service_account {
    # Default Compute Engine service account with full cloud-platform scope.
    scopes = ["cloud-platform"]
  }

  metadata = {
    enable-oslogin = "FALSE"
  }
}
