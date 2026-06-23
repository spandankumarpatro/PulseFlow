from sqlalchemy.orm import Session

from app.repositories.analytics_repository import (
    AnalyticsRepository,
)


class AnalyticsService:
    def __init__(self):
        self.repository = AnalyticsRepository()

    def generate_summary(
        self,
        db: Session,
    ):
        events = self.repository.get_all_events(db)

        plays = len(
            [
                e
                for e in events
                if e.event_type == "play"
            ]
        )

        likes = len(
            [
                e
                for e in events
                if e.event_type == "like"
            ]
        )

        skips = len(
            [
                e
                for e in events
                if e.event_type == "skip"
            ]
        )

        return {
            "total_events": len(events),
            "plays": plays,
            "likes": likes,
            "skips": skips,
        }