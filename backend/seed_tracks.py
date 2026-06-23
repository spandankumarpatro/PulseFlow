from app.core.database import SessionLocal
from app.models.track import Track

db = SessionLocal()

tracks = [
    Track(
        title="Midnight Drive",
        artist="Pulse Artist",
        genre="Synthwave",
        popularity_score=95,
    ),
    Track(
        title="Deep Focus",
        artist="Flow Beats",
        genre="Lo-Fi",
        popularity_score=91,
    ),
    Track(
        title="Neon Nights",
        artist="Retro Vision",
        genre="Synthwave",
        popularity_score=88,
    ),
    Track(
        title="Coding Session",
        artist="Byte Beats",
        genre="Lo-Fi",
        popularity_score=84,
    ),
]

for track in tracks:
    db.add(track)

db.commit()

print("Tracks seeded successfully.")