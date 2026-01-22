terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.16.0"
    }
  }
}

provider "google" {
  project = "terraform-demo-485118"
  region  = "europe-west2"
}

resource "google_storage_bucket" "terra-bkt" {
  name          = "terraform-demo--terra-bkt" # which has to be globally unique
  location      = "US"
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