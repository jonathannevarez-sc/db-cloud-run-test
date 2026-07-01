import os

from fastapi import FastAPI

app = FastAPI(title="db-cloud-run-test")


@app.get("/api/health")
def health():
    return {
        "status": "ok",
        "service": os.getenv("SERVICE_NAME", "db-cloud-run-test"),
        "environment": os.getenv("ENVIRONMENT", "unknown"),
    }


@app.get("/")
def root():
    return {"message": "Hello from Golden Path FastAPI"}

from app.db import check_connection  # noqa: E402


@app.get("/api/db-health")
def db_health():
    """Verify the Cloud SQL connection (IAM auth)."""
    check_connection()
    return {"status": "ok", "database": "reachable"}
