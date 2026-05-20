# gcp-test-cloudrun-service

A **hypothetical** Terraform configuration used as a fixture for
[`terraform-review-agent`](../). It is not deployed anywhere — its sole
purpose is to give the review agent a realistic, finding-rich target so we
can demonstrate and regression-test the security, cost, and style passes.

## What this is

A reasonably complete Cloud Run service stack:

- `cloudrun.tf` — `google_cloud_run_v2_service` with probes, autoscaling, and a Secret Manager env var
- `iam.tf` — runtime + deployer service accounts, `roles/run.invoker` for `allUsers`, log/metric/trace bindings
- `network.tf` — global anycast IP + serverless NEG fronting Cloud Run
- `ssl.tf` — Google-managed SSL certificate
- `armor.tf` — Cloud Armor policy: adaptive L7 DDoS, geo-block, preconfigured WAF rules, per-IP rate limiting
- `lb.tf` — external HTTPS load balancer (backend service, URL map, HTTPS proxy, modern SSL policy) + HTTP→HTTPS redirect
- `monitoring.tf` — uptime check + 5xx alert policy
- `secrets.tf` — `db_password` secret + accessor binding for the runtime SA
- `firewall.tf` — workload VPC + `0.0.0.0/0` ingress firewall rule
- `storage.tf` — GCS uploads bucket with `allUsers` read access
- `database.tf` — public Cloud SQL Postgres (HA, 1 TB SSD) + app DB/user
- `compute.tf` — A100 GPU trainer VMs (default SA, full scope, public IP)
- `cache.tf` — Memorystore for Redis (STANDARD_HA, auth + TLS disabled)
- `apis.tf` / `locals.tf` / `versions.tf` / `providers.tf` / `backend.tf` / `variables.tf` / `outputs.tf` — supporting wiring

## Why it exists

`terraform-review-agent` is a LangGraph multi-agent reviewer that runs three
specialists in parallel on a Terraform PR:

| Agent | What it looks for |
|---|---|
| **security** | `tfsec` + `checkov` findings (public IAM, missing TLS, etc.) |
| **cost** | `infracost` deltas vs. the base ref |
| **style** | `terraform fmt -check` + `tflint` findings |

For those passes to produce interesting output, the agent needs a target with
real Terraform — public-internet exposure, IAM grants, an external LB, a WAF
policy, autoscaling caps, monitoring. That's what this module provides.

The configuration is **intentionally imperfect** — it contains plausible
real-world choices that a thorough reviewer should flag (e.g. broad IAM
members, default-allow Cloud Armor rules, missing notification channels on
alert policies, `disable_on_destroy = false`). Treat any findings the agent
produces here as expected output, not as bugs in the fixture.

## Usage

This module is **not meant to be applied**. You can still run static checks
against it locally to compare against the agent's output:

```bash
terraform fmt -check -recursive
tflint
tfsec .
checkov -d .
```

To experiment with the agent against a real PR, open a pull request that
touches files in this directory in a repo that consumes the reusable
workflow (see the top-level `PLAN.md` §6).

## Files

```
gcp-test-cloudrun-service/
├── apis.tf                     # required Google APIs
├── armor.tf                    # Cloud Armor security policy
├── backend.tf                  # remote state (GCS)
├── cache.tf                    # Memorystore for Redis (HA)
├── cloudrun.tf                 # Cloud Run v2 service
├── compute.tf                  # GPU trainer VMs
├── database.tf                 # Cloud SQL Postgres instance
├── firewall.tf                 # workload VPC + firewall rules
├── iam.tf                      # service accounts + bindings
├── lb.tf                       # external HTTPS load balancer
├── locals.tf                   # shared labels + API list
├── monitoring.tf               # uptime check + 5xx alert
├── network.tf                  # global IP + serverless NEG
├── outputs.tf                  # LB IP, URLs, SA emails
├── providers.tf                # google / google-beta providers
├── secrets.tf                  # Secret Manager + accessor binding
├── ssl.tf                      # Google-managed SSL certificate
├── storage.tf                  # public GCS uploads bucket
├── terraform.tfvars.example    # filled-in sample inputs
├── variables.tf                # input variables
└── versions.tf                 # terraform + provider version pins
```
