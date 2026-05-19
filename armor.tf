resource "google_compute_security_policy" "edge" {
  project     = var.project_id
  name        = "${local.name_prefix}-armor"
  description = "Cloud Armor policy fronting ${var.service_name}."
  type        = "CLOUD_ARMOR"

  adaptive_protection_config {
    layer_7_ddos_defense_config {
      enable          = true
      rule_visibility = "STANDARD"
    }
  }

  advanced_options_config {
    json_parsing = "STANDARD"
    log_level    = "VERBOSE"
  }

  rule {
    action      = "deny(403)"
    priority    = 1000
    description = "Block requests from sanctioned regions."

    match {
      expr {
        expression = "origin.region_code.matches('^(${join("|", var.blocked_country_codes)})$')"
      }
    }
  }

  rule {
    action      = "deny(403)"
    priority    = 1100
    description = "OWASP CRS — SQL injection (sensitivity 2)."

    match {
      expr {
        expression = "evaluatePreconfiguredWaf('sqli-v33-stable', {'sensitivity': 2})"
      }
    }
  }

  rule {
    action      = "deny(403)"
    priority    = 1200
    description = "OWASP CRS — cross-site scripting (sensitivity 2)."

    match {
      expr {
        expression = "evaluatePreconfiguredWaf('xss-v33-stable', {'sensitivity': 2})"
      }
    }
  }

  rule {
    action      = "deny(403)"
    priority    = 1300
    description = "OWASP CRS — local file inclusion."

    match {
      expr {
        expression = "evaluatePreconfiguredWaf('lfi-v33-stable', {'sensitivity': 1})"
      }
    }
  }

  rule {
    action      = "deny(403)"
    priority    = 1400
    description = "OWASP CRS — remote code execution."

    match {
      expr {
        expression = "evaluatePreconfiguredWaf('rce-v33-stable', {'sensitivity': 1})"
      }
    }
  }

  rule {
    action      = "throttle"
    priority    = 2000
    description = "Per-IP rate limit."

    rate_limit_options {
      conform_action = "allow"
      exceed_action  = "deny(429)"
      enforce_on_key = "IP"

      rate_limit_threshold {
        count        = var.rate_limit_threshold_per_minute
        interval_sec = 60
      }
    }

    match {
      versioned_expr = "SRC_IPS_V1"
      config {
        src_ip_ranges = ["*"]
      }
    }
  }

  rule {
    action      = "allow"
    priority    = 2147483647
    description = "Default rule — allow."

    match {
      versioned_expr = "SRC_IPS_V1"
      config {
        src_ip_ranges = ["*"]
      }
    }
  }
}
