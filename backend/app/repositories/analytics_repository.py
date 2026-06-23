from sqlalchemy.orm import Session

from app.models.event import Event


class AnalyticsRepository:
    def get_all_events(
        self,
        db: Session,
    ):
        return db.query(Event).all()