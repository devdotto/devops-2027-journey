import os
import platform
from datetime import datetime, timezone
from fastapi import FastAPI

app = FastAPI(title="DevOps 2027 Q1 Service", version="1.0.0")


@app.get("/")
def root():
    return {
        "service": "devops-2027-q1-api",
        "environment": os.getenv("APP_ENV", "dev"),
        "timestamp_utc": datetime.now(timezone.utc).isoformat(),
    }


@app.get("/healthz")
def healthz():
    return {"status": "ok"}


@app.get("/readyz")
def readyz():
    return {"status": "ready"}


@app.get("/info")
def info():
    return {
        "python_version": platform.python_version(),
        "revision": os.getenv("K_REVISION", "local"),
        "region": os.getenv("APP_REGION", "local"),
    }
