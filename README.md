# db-cloud-run-test

FastAPI service on the Shop Golden Path.

## Local

```bash
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

## Deploy

Push to `main` → deploys to `dev`. Health: `/api/health`.

## Data store: Cloud SQL (PostgreSQL)

This service was generated with a Cloud SQL PostgreSQL instance attached, using
**IAM database authentication** (no password is created or stored).

**Chosen options**

| Option | Value |
|--------|-------|
| Engine | PostgreSQL (POSTGRES_16) |
| Tier | db-f1-micro |
| High availability | yes (REGIONAL) |
| IP mode | public |
| Database | golden_path_db |

**Runtime environment variables** (set by Terraform on Cloud Run)

| Variable | Meaning |
|----------|---------|
| `INSTANCE_CONNECTION_NAME` | `project:region:instance` |
| `DB_NAME` | application database name |
| `DB_IAM_USER` | IAM DB user (the runtime service account) |
| `DB_IP_TYPE` | `public` |

**Connection layer**: `app/db.py`
(kept separate from business logic). Health check exposed at `/api/db-health`.

**Deploy**

```bash
cd infra
terraform init \
  -backend-config="bucket=YOUR_ORG-goldenpath-tfstate" \
  -backend-config="prefix=services/db-cloud-run-test"
terraform apply -var-file=dev.tfvars   # single plan/apply provisions DB + service
```

The runtime service account is granted `roles/cloudsql.client` and
`roles/cloudsql.instanceUser` only. Required APIs are enabled by the module.
