import api from "./api";

export const getRecommendations = async (
    userId = "1"
) => {
    const response = await api.get(
        `/recommendations/?user_id=${userId}`
    );

    return response.data;
};