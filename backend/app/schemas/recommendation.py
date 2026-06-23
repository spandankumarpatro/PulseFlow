from pydantic import BaseModel


class RecommendationResponse(BaseModel):
    id: str
    title: str
    artist: str
    genre: str
    score: float
    reason: str