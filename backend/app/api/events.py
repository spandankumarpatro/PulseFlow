from fastapi import APIRouter
from fastapi import Depends

from sqlalchemy.orm import Session

from app.core.database import get_db

from app.schemas.event import UserEventRequest
from app.services.event_service import EventService

router = APIRouter(
    prefix="/events",
    tags=["Events"],
)

service = EventService()


@router.post("/")
def track_event(
    event: UserEventRequest,
    db: Session = Depends(get_db),
):
    return service.track_event(
        db=db,
        user_id=event.user_id,
        track_id=event.track_id,
        event_type=event.event_type,
    )


@router.get("/")
def get_events(
    db: Session = Depends(get_db),
):
    return service.get_events(db)