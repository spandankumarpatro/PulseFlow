import { useEffect, useState } from "react";

import {
    getAnalytics,
} from "../services/analyticsService";

export const useAnalytics = () => {

    const [analytics, setAnalytics] =
        useState(null);

    const [loading, setLoading] =
        useState(true);

    const [error, setError] =
        useState(null);

    useEffect(() => {

        const fetchAnalytics =
            async () => {

                try {

                    const data =
                        await getAnalytics();

                    setAnalytics(
                        data
                    );

                } catch (err) {

                    setError(
                        err.message
                    );

                } finally {

                    setLoading(
                        false
                    );

                }
            };

        fetchAnalytics();

    }, []);

    return {
        analytics,
        loading,
        error,
    };
};