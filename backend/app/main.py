from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api.analytics import (
    router as analytics_router,
)
from app.api.events import (
    router as event_router,
)
from app.api.recommendations import (
    router as recommendation_router,
)

app = FastAPI(
    title="PulseFlow API",
    version="1.0.0",
    description="AI-Powered Recommendation Platform",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:5173",
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(
    recommendation_router,
)

app.include_router(
    event_router,
)

app.include_router(
    analytics_router,
)


@app.get("/")
def root():
    return {
        "project": "PulseFlow",
        "status": "running",
    }


@app.get("/health")
def health():
    return {
        "status": "healthy",
    }