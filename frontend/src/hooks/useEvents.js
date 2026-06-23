import { useEffect, useState } from "react";

import {
    getEvents,
} from "../services/eventService";

export const useEvents = () => {

    const [events, setEvents] =
        useState([]);

    const [loading, setLoading] =
        useState(true);

    const [error, setError] =
        useState(null);

    useEffect(() => {

        const fetchEvents =
            async () => {

                try {

                    const data =
                        await getEvents();

                    setEvents(data);

                } catch (err) {

                    setError(
                        err.message
                    );

                } finally {

                    setLoading(false);
                }
            };

        fetchEvents();

    }, []);

    return {
        events,
        loading,
        error,
    };
};