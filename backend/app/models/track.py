from sqlalchemy import Column
from sqlalchemy import Float
from sqlalchemy import Integer
from sqlalchemy import String

from app.core.database import Base


class Track(Base):
    __tablename__ = "tracks"

    id = Column(
        Integer,
        primary_key=True,
        index=True,
    )

    title = Column(
        String,
        nullable=False,
    )

    artist = Column(
        String,
        nullable=False,
    )

    genre = Column(
        String,
        nullable=False,
    )

    popularity_score = Column(
        Float,
        default=0,
    )