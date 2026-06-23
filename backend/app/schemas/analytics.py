from pydantic import BaseModel


class AnalyticsResponse(BaseModel):
    total_events: int
    plays: int
    likes: int
    skips: int