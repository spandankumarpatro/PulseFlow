import MainLayout from "../layouts/MainLayout";

import RecommendationCard from
    "../components/RecommendationCard";

import {
    useRecommendations,
} from "../hooks/useRecommendations";

function Recommendations() {

    const {
        recommendations,
        loading,
        error,
    } = useRecommendations("1");

    if (loading) {
        return (
            <MainLayout>
                <h2>
                    Loading Recommendations...
                </h2>
            </MainLayout>
        );
    }

    if (error) {
        return (
            <MainLayout>
                <h2>
                    Error: {error}
                </h2>
            </MainLayout>
        );
    }

    return (
        <MainLayout>

            <h1
                style={{
                    marginBottom: "30px",
                }}
            >
                Recommendations
            </h1>

            <div className="recommendation-grid">

                {
                    recommendations.map(
                        (track) => (
                            <RecommendationCard
                                key={track.id}
								id={track.id}
                                title={track.title}
                                artist={track.artist}
                                genre={track.genre}
                                score={track.score}
                                affinity={
                                    track.genre_affinity
                                }
                            />
                        )
                    )
                }

            </div>

        </MainLayout>
    );
}

export default Recommendations;