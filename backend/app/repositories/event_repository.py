from sqlalchemy.orm import Session

from app.models.event import Event
from app.models.track import Track


class EventRepository:

    def create_event(
        self,
        db: Session,
        user_id: str,
        track_id: str,
        event_type: str,
    ):
        event = Event(
            user_id=user_id,
            track_id=track_id,
            event_type=event_type,
        )

        db.add(event)
        db.commit()
        db.refresh(event)

        return event

    def get_events(
        self,
        db: Session,
    ):

        events = db.query(Event).all()

        result = []

        for event in events:

            try:

                track_id = int(
                    event.track_id
                )

                track = (
                    db.query(Track)
                    .filter(
                        Track.id == track_id
                    )
                    .first()
                )

            except ValueError:

                track = None

            result.append(
                {
                    "id": event.id,
                    "user_id": event.user_id,
                    "track_id": event.track_id,
                    "event_type": event.event_type,
                    "track_title":
                        track.title if track else "Unknown",
                    "track_artist":
                        track.artist if track else "Unknown",
                }
            )

        return result