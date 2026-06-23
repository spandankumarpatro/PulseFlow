from sqlalchemy.orm import Session

from app.models.track import Track


class RecommendationRepository:
    def get_tracks(
        self,
        db: Session,
    ):
        return db.query(Track).all()