import { useEvents } from "../hooks/useEvents";

function ActivityFeed() {

    const {
        events,
        loading,
        error,
    } = useEvents();

    if (loading) {
        return (
            <div className="activity-feed">
                Loading Activity...
            </div>
        );
    }

    if (error) {
        return (
            <div className="activity-feed">
                Error loading activity
            </div>
        );
    }

    const getIcon = (type) => {

        switch (type) {

            case "play":
                return "▶️";

            case "like":
                return "❤️";

            case "skip":
                return "⏭️";

            default:
                return "📌";
        }
    };

    const getAction = (type) => {

        switch (type) {

            case "play":
                return "Played";

            case "like":
                return "Liked";

            case "skip":
                return "Skipped";

            default:
                return type;
        }
    };

    return (

        <div className="activity-feed">

            <h2>
                Recent Activity
            </h2>

            {
                events
                    .slice()
                    .reverse()
                    .slice(0, 5)
                    .map((event) => (

                        <div
                            key={event.id}
                            className="activity-item"
                        >

                            <span>

                                {getIcon(
                                    event.event_type
                                )}

                                {" "}

                                {getAction(
                                    event.event_type
                                )}

                                {" "}

                                <strong>
                                    {
                                        event.track_title
                                    }
                                </strong>

                            </span>

                        </div>

                    ))
            }

        </div>

    );
}

export default ActivityFeed;