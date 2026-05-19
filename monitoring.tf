resource "google_monitoring_uptime_check_config" "https" {
  project      = var.project_id
  display_name = "${var.service_name} HTTPS uptime"
  timeout      = "10s"
  period       = "60s"

  http_check {
    path           = "/healthz"
    port           = 443
    use_ssl        = true
    validate_ssl   = true
    request_method = "GET"
  }

  monitored_resource {
    type = "uptime_url"
    labels = {
      host       = var.domain_name
      project_id = var.project_id
    }
  }
}

resource "google_monitoring_alert_policy" "five_xx_rate" {
  project      = var.project_id
  display_name = "${var.service_name} 5xx rate"
  combiner     = "OR"

  conditions {
    display_name = "5xx > 1% over 5m"

    condition_threshold {
      filter = join(" AND ", [
        "resource.type = \"cloud_run_revision\"",
        "resource.labels.service_name = \"${var.service_name}\"",
        "metric.type = \"run.googleapis.com/request_count\"",
        "metric.labels.response_code_class = \"5xx\"",
      ])
      duration        = "300s"
      comparison      = "COMPARISON_GT"
      threshold_value = 0.01

      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_RATE"
      }
    }
  }

  notification_channels = []
}
