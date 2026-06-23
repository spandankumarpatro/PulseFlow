from app.core.database import Base
from app.core.database import engine

from app.models.event import Event
from app.models.track import Track

Base.metadata.create_all(bind=engine)

print("Tables created successfully.")