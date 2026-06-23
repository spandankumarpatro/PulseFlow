from app.core.database import SessionLocal
from app.models.event import Event

db = SessionLocal()

events = [
    Event(
        user_id="1",
        track_id="1",
        event_type="play",
    ),
    Event(
        user_id="1",
        track_id="1",
        event_type="like",
    ),
    Event(
        user_id="1",
        track_id="3",
        event_type="play",
    ),
    Event(
        user_id="1",
        track_id="3",
        event_type="play",
    ),
    Event(
        user_id="1",
        track_id="2",
        event_type="skip",
    ),
]

for event in events:
    db.add(event)

db.commit()

print("Events seeded successfully.")