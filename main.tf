# Enable required APIs
resource "google_project_service" "run" {
  project = var.project_id
  service = "run.googleapis.com"
}

# A basic public Cloud Run service using Google's hello container
resource "google_cloud_run_v2_service" "hello" {
  name     = "hello-service"
  location = var.region

  # Make sure API is enabled first
  depends_on = [google_project_service.run]

  template {
    containers {
      image = "us-docker.pkg.dev/cloudrun/container/hello"
    }
  }

  ingress = "INGRESS_TRAFFIC_ALL"
}

# Allow unauthenticated invoker (public)
resource "google_cloud_run_v2_service_iam_member" "public_invoker" {
  location = google_cloud_run_v2_service.hello.location
  name     = google_cloud_run_v2_service.hello.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}
