import {
    createEvent,
} from "../services/eventService";

function RecommendationCard({
    id,
    title,
    artist,
    genre,
    score,
    affinity,
}) {

    const sendEvent = async (
        eventType
    ) => {

        try {

            await createEvent({
                user_id: "1",
                track_id: String(id),
                event_type: eventType,
            });

            alert(
                `${eventType} recorded`
            );

        } catch (error) {

            console.error(error);

            alert(
                "Failed to record event"
            );
        }
    };

    return (
        <div className="recommendation-card">

            <div className="recommendation-top">

                <h3>
                    {title}
                </h3>

                <span>
                    Score: {score}
                </span>

            </div>

            <p>
                Artist: {artist}
            </p>

            <p>
                Genre: {genre}
            </p>

            <p>
                Genre Affinity: {affinity}
            </p>

            <div className="action-buttons">

                <button
                    onClick={() =>
                        sendEvent("play")
                    }
                >
                    ▶ Play
                </button>

                <button
                    onClick={() =>
                        sendEvent("like")
                    }
                >
                    ❤️ Like
                </button>

                <button
                    onClick={() =>
                        sendEvent("skip")
                    }
                >
                    ⏭ Skip
                </button>

            </div>

        </div>
    );
}

export default RecommendationCard;