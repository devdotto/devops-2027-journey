# Q1 Project: Hardened Containerized API on GCP Cloud Run via Terraform

## Architecture

```text
Developer / GitHub Actions CI
   │
   ├── 1. Build multi-stage non-root Docker image (Python FastAPI)
   ├── 2. Push to GCP Artifact Registry (asia-southeast1)
   └── 3. Terraform provisions:
          ├── Artifact Registry repository
          ├── Least-privilege runtime Service Account
          └── Cloud Run v2 Service (scales to zero, /healthz liveness probe)
```

## Local Test (Zero Cloud Cost)

```bash
cd q1-terraform-cloudrun/app
docker build -t q1-api:local .
docker run --rm -p 8080:8080 q1-api:local
```

Verify in another terminal:
```bash
curl http://127.0.0.1:8080/healthz
curl http://127.0.0.1:8080/info
```

## Deploy to GCP with Terraform

1. Authenticate with `gcloud`:
   ```bash
   gcloud auth login
   gcloud auth application-default login
   gcloud config set project YOUR_GCP_PROJECT_ID
   ```
2. Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars` and set your `project_id`.
3. Create the Artifact Registry repo first, push your image, then apply the full stack:
   ```bash
   cd q1-terraform-cloudrun/terraform
   terraform init
   terraform apply -target=google_artifact_registry_repository.app_repo

   # Authenticate Docker to Artifact Registry & push
   gcloud auth configure-docker asia-southeast1-docker.pkg.dev
   docker build -t asia-southeast1-docker.pkg.dev/YOUR_GCP_PROJECT_ID/devops-2027-apps/q1-api:v1 ../app
   docker push asia-southeast1-docker.pkg.dev/YOUR_GCP_PROJECT_ID/devops-2027-apps/q1-api:v1

   # Deploy Cloud Run + least-privilege IAM
   terraform apply
   ```
4. **Always clean up when done experimenting:**
   ```bash
   terraform destroy
   ```

## Stretch Goals (Level Up Before Q2)
- [ ] Move Terraform state to a remote **GCS bucket** with state locking.
- [ ] Replace static credentials in GitHub Actions with **Workload Identity Federation (WIF)** for keyless deploys.
- [ ] Add container vulnerability scanning (Trivy) into `.github/workflows/q1-ci-terraform-docker.yml`.
