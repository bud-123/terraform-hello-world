terraform {
  required_version = ">= 1.5.7"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.40" # recent 5.x
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
