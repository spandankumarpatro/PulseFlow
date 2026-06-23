from fastapi import APIRouter
from fastapi import Depends

from sqlalchemy.orm import Session

from app.core.database import get_db

from app.services.analytics_service import (
    AnalyticsService,
)

router = APIRouter(
    prefix="/analytics",
    tags=["Analytics"],
)

analytics_service = AnalyticsService()


@router.get("/")
def get_analytics(
    db: Session = Depends(get_db),
):
    return analytics_service.generate_summary(
        db,
    )