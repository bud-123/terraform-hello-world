# GCP Cloud Run with Terraform

Deploys a simple "Hello World" web service to Google Cloud Run.

## Prerequisites

- Terraform installed
- `gcloud auth application-default login`
- GCP project with billing enabled
   ```


## Quick Start

1. To get started, we set our project ID in `terraform.tfvars`:
   ```
   project_id = "our-project-id"
   ```

2. Deploy:
   ```bash
   terraform init
   terraform apply
   ```

3. Get our URL:
   ```bash
   terraform output service_url
   ```

## What You Get

A public web service at a URL like: `https://hello-service-xxxxx-uc.a.run.app`

## Cleanup

```bash
terraform destroy
```


