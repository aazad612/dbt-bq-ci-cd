output "dbt_dev_sa_email" {
  description = "Email of the dbt developer service account"
  value       = google_service_account.dbt_dev.email
}

output "dbt_cicd_sa_email" {
  description = "Email of the dbt CI/CD service account"
  value       = google_service_account.dbt_cicd.email
}

# Key JSON outputs — pipe these to files after apply:
#   terraform output -raw dbt_dev_sa_key | base64 --decode > dbt-dev-sa-key.json
#   terraform output -raw dbt_cicd_sa_key | base64 --decode > dbt-cicd-sa-key.json
# Then upload the JSON content to dbt Cloud as service account credentials.
# Do NOT commit these key files to git.

output "dbt_dev_sa_key" {
  description = "Base64-encoded JSON key for dbt-dev-sa"
  value       = google_service_account_key.dbt_dev_key.private_key
  sensitive   = true
}

output "dbt_cicd_sa_key" {
  description = "Base64-encoded JSON key for dbt-cicd-sa"
  value       = google_service_account_key.dbt_cicd_key.private_key
  sensitive   = true
}
