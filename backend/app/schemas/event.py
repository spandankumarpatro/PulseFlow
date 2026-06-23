from pydantic import BaseModel


class UserEventRequest(BaseModel):
    user_id: str
    track_id: str
    event_type: str