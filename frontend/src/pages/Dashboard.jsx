import MainLayout from "../layouts/MainLayout";
import StatCard from "../components/StatCard";
import SystemHealthCard from "../components/SystemHealthCard";
import ActivityFeed from "../components/ActivityFeed";

import { useAnalytics } from "../hooks/useAnalytics";

function Dashboard() {

    const {
        analytics,
        loading,
        error,
    } = useAnalytics();

    if (loading) {
        return (
            <MainLayout>
                <h2>
                    Loading Dashboard...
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

            <section className="dashboard-header">

                <h1>
                    PulseFlow Dashboard
                </h1>

                <p>
                    AI-Powered Cloud-Native
                    Recommendation Platform
                </p>

            </section>

            <section className="stats-grid">

                <StatCard
                    title="Total Events"
                    value={analytics.total_events}
                    subtitle="User interactions"
                    icon="📊"
                />

                <StatCard
                    title="Plays"
                    value={analytics.plays}
                    subtitle="Track plays"
                    icon="▶️"
                />

                <StatCard
                    title="Likes"
                    value={analytics.likes}
                    subtitle="Liked tracks"
                    icon="❤️"
                />

                <StatCard
                    title="Skips"
                    value={analytics.skips}
                    subtitle="Skipped tracks"
                    icon="⏭️"
                />

            </section>

            <section
                style={{
                    marginTop: "40px",
                }}
            >

                <SystemHealthCard />

                <ActivityFeed />

            </section>

        </MainLayout>
    );
}

export default Dashboard;