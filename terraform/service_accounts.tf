# --- dbt-dev-sa: used by developers and dbt Cloud Development environment ---
resource "google_service_account" "dbt_dev" {
  account_id   = "dbt-dev-sa"
  display_name = "dbt Developer Service Account"
  description  = "Used by dbt Cloud Development environment (dev_dbt dataset)"
  project      = var.project_id
}

resource "google_service_account_key" "dbt_dev_key" {
  service_account_id = google_service_account.dbt_dev.name
}

# --- dbt-cicd-sa: used by dbt Cloud CI and Production jobs ---
resource "google_service_account" "dbt_cicd" {
  account_id   = "dbt-cicd-sa"
  display_name = "dbt CI/CD Service Account"
  description  = "Used by dbt Cloud CI job (test_dbt) and Production job (prod_dbt)"
  project      = var.project_id
}

resource "google_service_account_key" "dbt_cicd_key" {
  service_account_id = google_service_account.dbt_cicd.name
}
