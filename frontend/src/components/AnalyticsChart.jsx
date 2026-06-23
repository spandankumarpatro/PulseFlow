import {
    BarChart,
    Bar,
    XAxis,
    YAxis,
    Tooltip,
} from "recharts";

function AnalyticsChart({ analytics }) {

    const data = [
        {
            name: "Plays",
            value: analytics.plays,
        },
        {
            name: "Likes",
            value: analytics.likes,
        },
        {
            name: "Skips",
            value: analytics.skips,
        },
    ];

    return (
        <div className="chart-container">

            <h2>
                Engagement Analytics
            </h2>

            <BarChart
                width={700}
                height={350}
                data={data}
            >

                <XAxis dataKey="name" />

                <YAxis />

                <Tooltip />

                <Bar
                    dataKey="value"
                />

            </BarChart>

        </div>
    );
}

export default AnalyticsChart;