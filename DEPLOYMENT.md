# Deployment guide

The project is deployed as eight Docker containers: React frontend, API
gateway, Eureka server, four business services, and MySQL. The frontend's
Nginx server proxies `/api/*` to the gateway, so the browser and API use one
public URL and no CORS configuration is needed.

## Local demonstration

1. Install Docker Desktop with Docker Compose.
2. Copy `.env.example` to `.env`, replacing every placeholder with a long
   plain-text value. For this configuration, hexadecimal secrets are safest.
3. Run `docker compose up --build -d` from the repository root.
4. Open `http://localhost:8080` for the complete frontend; use
   `http://localhost:8761` to show the Eureka dashboard in the viva.
5. Use `docker compose logs -f` for startup logs. Stop with
   `docker compose down`; add `-v` only if you intend to delete database data.

## GitHub Actions and GHCR

The workflow at `.github/workflows/ci.yml` builds the React app, runs Maven
tests for each backend service, and on every push to `master` publishes seven
container images to GitHub Container Registry (GHCR). It uses GitHub's
repository `GITHUB_TOKEN`, so no personal token is required to publish.

After the first successful run, set each `logifleet-*` image package to
**public** in GitHub Packages. The AWS host must be able to pull the images;
using public course-project images avoids placing a registry password on it.

## AWS deployment with Terraform

`terraform/` provisions a dedicated VPC, public subnet, security group, and
Ubuntu 24.04 EC2 host. The host installs Docker, pulls the seven GHCR images,
and exposes only port 80 for the frontend/API. The default `t3.medium` runs
five Java services, Eureka, Nginx, and MySQL; it is a billable resource.

1. Install Terraform 1.6+ and configure AWS credentials.
2. Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars`.
3. Replace secret placeholders and retain `image_repository =
   "ghcr.io/git-shubham94"`.
4. Run from `terraform/`:

   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

5. The `application_url` output is the public deployment URL. Demonstrate the
   full workflow in the browser: register, log in, then use the UI to create a
   vehicle, trip, or maintenance record.

Run `terraform destroy` when the review is complete to stop charges.
