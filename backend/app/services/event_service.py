from sqlalchemy.orm import Session

from app.repositories.event_repository import (
    EventRepository,
)


class EventService:
    def __init__(self):
        self.repository = EventRepository()

    def track_event(
        self,
        db: Session,
        user_id: str,
        track_id: str,
        event_type: str,
    ):
        return self.repository.create_event(
            db=db,
            user_id=user_id,
            track_id=track_id,
            event_type=event_type,
        )

    def get_events(
        self,
        db: Session,
    ):
        return self.repository.get_events(db)