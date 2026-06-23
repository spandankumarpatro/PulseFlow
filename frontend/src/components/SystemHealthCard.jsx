function SystemHealthCard() {
    return (
        <div className="system-health-card">

            <h2>
                Platform Status
            </h2>

            <div className="health-item">
                <span>FastAPI</span>
                <span className="healthy">
                    Online
                </span>
            </div>

            <div className="health-item">
                <span>PostgreSQL</span>
                <span className="healthy">
                    Connected
                </span>
            </div>

            <div className="health-item">
                <span>Redis</span>
                <span className="healthy">
                    Active
                </span>
            </div>

            <div className="health-item">
                <span>Docker</span>
                <span className="healthy">
                    Running
                </span>
            </div>

        </div>
    );
}

export default SystemHealthCard;