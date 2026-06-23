import MainLayout from "../layouts/MainLayout";
import StatCard from "../components/StatCard";
import AnalyticsChart from "../components/AnalyticsChart";

import {
    useAnalytics,
} from "../hooks/useAnalytics";

function Analytics() {

    const {
        analytics,
        loading,
        error,
    } = useAnalytics();

    if (loading) {
        return (
            <MainLayout>
                <h2>
                    Loading Analytics...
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
                Analytics Dashboard
            </h1>

            <div className="stats-grid">

                <StatCard
                    title="Total Events"
                    value={analytics.total_events}
                    subtitle="Interactions"
                    icon="📊"
                />

                <StatCard
                    title="Plays"
                    value={analytics.plays}
                    subtitle="Track Plays"
                    icon="▶️"
                />

                <StatCard
                    title="Likes"
                    value={analytics.likes}
                    subtitle="Liked Tracks"
                    icon="❤️"
                />

                <StatCard
                    title="Skips"
                    value={analytics.skips}
                    subtitle="Skipped Tracks"
                    icon="⏭️"
                />

            </div>

            <section
                style={{
                    marginTop: "40px",
                }}
            >

                <AnalyticsChart
                    analytics={analytics}
                />

            </section>

        </MainLayout>
    );
}

export default Analytics;