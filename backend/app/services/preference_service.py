from collections import defaultdict

from sqlalchemy.orm import Session

from app.models.event import Event
from app.models.track import Track


class PreferenceService:
    def build_genre_affinity(
        self,
        db: Session,
        user_id: str,
    ):
        events = (
            db.query(Event)
            .filter(Event.user_id == user_id)
            .all()
        )

        affinity = defaultdict(float)

        for event in events:
            track = (
                db.query(Track)
                .filter(
                    Track.id == int(event.track_id)
                )
                .first()
            )

            if not track:
                continue

            if event.event_type == "play":
                affinity[track.genre] += 1

            elif event.event_type == "like":
                affinity[track.genre] += 3

            elif event.event_type == "skip":
                affinity[track.genre] -= 2

        return dict(affinity)