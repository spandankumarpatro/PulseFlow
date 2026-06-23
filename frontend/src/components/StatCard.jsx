import "../styles/stat-card.css";

function StatCard({
    title,
    value,
    subtitle,
    icon,
}) {
    return (
        <div className="stat-card">

            <div className="stat-card-header">

                <div className="stat-card-icon">
                    {icon}
                </div>

                <div>

                    <h3 className="stat-card-title">
                        {title}
                    </h3>

                    <p className="stat-card-subtitle">
                        {subtitle}
                    </p>

                </div>

            </div>

            <div className="stat-card-value">
                {value}
            </div>

        </div>
    );
}

export default StatCard;