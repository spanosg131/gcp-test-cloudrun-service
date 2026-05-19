output "cloud_run_service_url" {
  description = "Direct (non-LB) URL exposed by Cloud Run."
  value       = google_cloud_run_v2_service.this.uri
}

output "load_balancer_ip" {
  description = "Anycast IP for the external HTTPS load balancer. Point your DNS A record here."
  value       = google_compute_global_address.lb_ip.address
}

output "load_balancer_url" {
  description = "Public HTTPS URL served by the load balancer."
  value       = "https://${var.domain_name}"
}

output "managed_ssl_certificate_name" {
  description = "Name of the Google-managed SSL certificate."
  value       = google_compute_managed_ssl_certificate.default.name
}

output "cloud_armor_policy_name" {
  description = "Cloud Armor policy attached to the backend service."
  value       = google_compute_security_policy.edge.name
}

output "runtime_service_account_email" {
  description = "Runtime service account used by the Cloud Run service."
  value       = google_service_account.runtime.email
}

output "deployer_service_account_email" {
  description = "Service account that CI should impersonate to deploy new revisions."
  value       = google_service_account.deployer.email
}
