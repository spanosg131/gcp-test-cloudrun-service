terraform {
  backend "gcs" {
    bucket = "acme-tfstate-prod"
    prefix = "cloudrun/widget-api"
  }
}
