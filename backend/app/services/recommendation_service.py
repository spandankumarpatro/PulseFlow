import json

from sqlalchemy.orm import Session

from app.core.redis_client import redis_client

from app.repositories.recommendation_repository import (
    RecommendationRepository,
)

from app.services.preference_service import (
    PreferenceService,
)


class RecommendationService:
    def __init__(self):
        self.repository = RecommendationRepository()
        self.preference_service = PreferenceService()

    def get_recommendations(
        self,
        db: Session,
        user_id: str = "1",
    ):
        cache_key = (
            f"recommendations:{user_id}"
        )

        cached_result = redis_client.get(
            cache_key
        )

        if cached_result:
            print(
                f"REDIS CACHE HIT -> {cache_key}"
            )

            return json.loads(
                cached_result
            )

        print(
            f"REDIS CACHE MISS -> {cache_key}"
        )

        tracks = self.repository.get_tracks(
            db
        )

        affinity = (
            self.preference_service
            .build_genre_affinity(
                db=db,
                user_id=user_id,
            )
        )

        recommendations = []

        for track in tracks:

            genre_bonus = affinity.get(
                track.genre,
                0,
            )

            final_score = (
                track.popularity_score
                + genre_bonus
            )

            recommendations.append(
                {
                    "id": track.id,
                    "title": track.title,
                    "artist": track.artist,
                    "genre": track.genre,
                    "popularity_score":
                        track.popularity_score,
                    "genre_affinity":
                        genre_bonus,
                    "score":
                        final_score,
                }
            )

        recommendations.sort(
            key=lambda x: x["score"],
            reverse=True,
        )

        redis_client.setex(
            cache_key,
            300,
            json.dumps(
                recommendations
            ),
        )

        print(
            f"REDIS CACHE SET -> {cache_key}"
        )

        return recommendations