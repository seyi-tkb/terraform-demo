terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.16.0"
    }
  }
}

provider "google" {
  credentials = file(var.credentials)
  project     = var.project
  region      = var.region
}

resource "google_storage_bucket" "terra-bkt" {
  name          = var.gcs_bucket_name # which has to be globally unique
  location      = var.location
  force_destroy = true

  # after 3 days, delete files in bucket
  lifecycle_rule {
    condition {
      age = 3
    }
    action {
      type = "Delete"
    }
  }

  # after a day, clean up files that did not completely load
  lifecycle_rule {
    condition {
      age = 1
    }
    action {
      type = "AbortIncompleteMultipartUpload"
    }
  }
}


resource "google_bigquery_dataset" "terra-dtst" {
  dataset_id = var.bq_dataset_name
}
