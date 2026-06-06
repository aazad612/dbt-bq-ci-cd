# dbt-dev-sa: BigQuery job runner (project-level, needed to submit BQ jobs)
resource "google_project_iam_member" "dbt_dev_job_user" {
  project = var.project_id
  role    = "roles/bigquery.jobUser"
  member  = "serviceAccount:${google_service_account.dbt_dev.email}"
}

# dbt-dev-sa: data editor on dev_dbt only
resource "google_bigquery_dataset_iam_member" "dbt_dev_editor_dev" {
  project    = var.project_id
  dataset_id = google_bigquery_dataset.dev_dbt.dataset_id
  role       = "roles/bigquery.dataEditor"
  member     = "serviceAccount:${google_service_account.dbt_dev.email}"
}

# dbt-dev-sa: metadata viewer so it can read INFORMATION_SCHEMA
resource "google_project_iam_member" "dbt_dev_metadata_viewer" {
  project = var.project_id
  role    = "roles/bigquery.metadataViewer"
  member  = "serviceAccount:${google_service_account.dbt_dev.email}"
}

# dbt-cicd-sa: BigQuery job runner (project-level)
resource "google_project_iam_member" "dbt_cicd_job_user" {
  project = var.project_id
  role    = "roles/bigquery.jobUser"
  member  = "serviceAccount:${google_service_account.dbt_cicd.email}"
}

# dbt-cicd-sa: data editor on test_dbt (CI runs)
resource "google_bigquery_dataset_iam_member" "dbt_cicd_editor_test" {
  project    = var.project_id
  dataset_id = google_bigquery_dataset.test_dbt.dataset_id
  role       = "roles/bigquery.dataEditor"
  member     = "serviceAccount:${google_service_account.dbt_cicd.email}"
}

# dbt-cicd-sa: data editor on prod_dbt (production runs)
resource "google_bigquery_dataset_iam_member" "dbt_cicd_editor_prod" {
  project    = var.project_id
  dataset_id = google_bigquery_dataset.prod_dbt.dataset_id
  role       = "roles/bigquery.dataEditor"
  member     = "serviceAccount:${google_service_account.dbt_cicd.email}"
}

# dbt-cicd-sa: metadata viewer for INFORMATION_SCHEMA access
resource "google_project_iam_member" "dbt_cicd_metadata_viewer" {
  project = var.project_id
  role    = "roles/bigquery.metadataViewer"
  member  = "serviceAccount:${google_service_account.dbt_cicd.email}"
}
