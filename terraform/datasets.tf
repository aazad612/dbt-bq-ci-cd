resource "google_bigquery_dataset" "dev_dbt" {
  dataset_id  = "dev_dbt"
  description = "dbt development environment"
  location    = var.bq_location
  project     = var.project_id

  labels = {
    env     = "dev"
    managed = "terraform"
  }
}

resource "google_bigquery_dataset" "test_dbt" {
  dataset_id  = "test_dbt"
  description = "dbt CI/staging environment — used by PR checks"
  location    = var.bq_location
  project     = var.project_id

  labels = {
    env     = "test"
    managed = "terraform"
  }
}

resource "google_bigquery_dataset" "prod_dbt" {
  dataset_id  = "prod_dbt"
  description = "dbt production environment"
  location    = var.bq_location
  project     = var.project_id

  labels = {
    env     = "prod"
    managed = "terraform"
  }
}
