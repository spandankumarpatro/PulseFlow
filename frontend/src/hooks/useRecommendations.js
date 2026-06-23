import { useEffect, useState } from "react";

import {
    getRecommendations,
} from "../services/recommendationService";

export const useRecommendations = (
    userId = "1"
) => {

    const [recommendations, setRecommendations] =
        useState([]);

    const [loading, setLoading] =
        useState(true);

    const [error, setError] =
        useState(null);

    useEffect(() => {

        const fetchRecommendations =
            async () => {

                try {

                    const data =
                        await getRecommendations(
                            userId
                        );

                    setRecommendations(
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

        fetchRecommendations();

    }, [userId]);

    return {
        recommendations,
        loading,
        error,
    };
};