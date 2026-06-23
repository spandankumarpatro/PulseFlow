from fastapi import APIRouter
from fastapi import Depends

from sqlalchemy.orm import Session

from app.core.database import get_db

from app.services.recommendation_service import (
    RecommendationService,
)

router = APIRouter(
    prefix="/recommendations",
    tags=["Recommendations"],
)

service = RecommendationService()


@router.get("/")
def get_recommendations(
    user_id: str = "1",
    db: Session = Depends(get_db),
):
    return service.get_recommendations(
        db=db,
        user_id=user_id,
    )